import 'package:dio/dio.dart';

import '../../auth/auth_session_notifier.dart';
import '../../auth/bearer_token.dart';
import '../../auth/token_expiry.dart';
import '../../constants/api_endpoints.dart';
import '../../constants/app_constants.dart';
import '../../localization/app_language.dart';
import '../../service/secure_storage_service.dart';
import '../network_state_manager.dart';

class MainNetworkInterceptor extends Interceptor {
  final Dio _dio;
  final NetworkStateNotifier _networkStateManager;
  final SecureStorageService _secureStorage;
  final AuthSessionNotifier _authSession;

  Future<bool>? _refreshTokenFuture;

  final Future<String?> Function()? renewSession;
  final Duration renewBeforeExpiry;
  Future<String?>? _renewal;
  String? _renewedFrom;
  String? _renewedTo;

  static const _sessionRetryKey = 'session_retry';

  MainNetworkInterceptor(
    this._dio,
    this._networkStateManager,
    this._secureStorage,
    this._authSession, {
    this.renewSession,
    this.renewBeforeExpiry = const Duration(minutes: 2),
  });

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Left out until the language is known, so the server default still applies.
    final language = AppLanguage.code;
    if (language != null) options.headers['Accept-Language'] = language;

    if (!_isAuthEndpoint(options.path)) {
      var token = normalizeBearerToken(await _secureStorage.readToken());
      if (token != null && renewSession != null && _expiresSoon(token)) {
        try {
          token = await _renewedToken(token) ?? token;
        } catch (_) {
        }
      }
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
        options.headers['X-Authorization'] = 'Bearer $token';
      }
    }
    return handler.next(options);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    final body = response.data;
    if (body is Map &&
        body['status'] == false &&
        _isSessionRejectedCode(body) &&
        !_isAuthEndpoint(response.requestOptions.path)) {
      final Response? retried;
      try {
        retried = await _retryWithRenewedSession(response.requestOptions);
      } on DioException catch (e) {
        return handler.reject(e);
      } catch (_) {
        return handler.next(response);
      }
      if (retried != null) return handler.next(retried);
      await _onUnauthorized(response.requestOptions);
    }
    return handler.next(response);
  }

  static bool _isQuickRequestPath(String path) =>
      path.contains(ApiEndpoints.quickRequests);

  static bool _isSessionRejectedCode(Map body) {
    for (final key in const ['code', 'error']) {
      final value = body[key];
      if (value is String &&
          confirmedSessionRejectionCodes.contains(value.trim().toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        (err.error?.toString().contains('SocketException') ?? false)) {
      _networkStateManager.setConnectionLost();
      if (NetworkStateNotifier.isReplayable(err.requestOptions)) {
        _networkStateManager.addFailedRequest(err.requestOptions, handler);
        return;
      }
      return handler.next(err);
    }

    final forbiddenBody = err.response?.data;
    // A role-mismatch 401 means the session is fine but this route's guard
    // does not accept a cashier token: no renewal, no retry, no sign-out.
    if (isTokenRoleMismatch(forbiddenBody)) return handler.next(err);
    final sessionRejected = (err.response?.statusCode == 401 &&
            !_isAuthEndpoint(err.requestOptions.path) &&
            forbiddenBody is Map &&
            _isSessionRejectedCode(forbiddenBody)) ||
        (err.response?.statusCode == 403 &&
            _isQuickRequestPath(err.requestOptions.path) &&
            forbiddenBody is Map &&
            _isSessionRejectedCode(forbiddenBody));
    if (sessionRejected) {
      final Response? retried;
      try {
        retried = await _retryWithRenewedSession(err.requestOptions);
      } on DioException catch (e) {
        return handler.next(e);
      } catch (_) {
        return handler.next(err);
      }
      if (retried != null) return handler.resolve(retried);
      await _onUnauthorized(err.requestOptions);
      return handler.next(err);
    }

    // if (err.response?.statusCode == 401 && !_isAuthEndpoint(err.requestOptions.path)) {
    //   final success = await _handleTokenRefresh();
    //   if (success) {
    //     try {
    //       final newToken = await _secureStorage.readToken();
    //       err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
    //       final response = await _retryRequest(err.requestOptions);
    //       return handler.resolve(response);
    //     } catch (e) {
    //       return handler.reject(
    //         e is DioException ? e : DioException(requestOptions: err.requestOptions, error: e),
    //       );
    //     }
    //   } else {
    //     _networkStateManager.forceLogout();
    //     await _authSession.signOut();
    //   }
    // }

    return handler.next(err);
  }

  Future<void>? _sessionRejection;

  bool _expiresSoon(String token) {
    final expiry = tokenExpiry(token);
    if (expiry == null) return false;
    return !expiry.isAfter(DateTime.now().toUtc().add(renewBeforeExpiry));
  }

  Future<Response?> _retryWithRenewedSession(RequestOptions options) async {
    if (options.extra[_sessionRetryKey] == true) return null;
    final sentToken = _bearerToken(options.headers['Authorization']) ??
        _bearerToken(options.headers['X-Authorization']);
    if (sentToken == null) return null;
    final token = await _renewedToken(sentToken);
    if (token == null) return null;
    options.extra[_sessionRetryKey] = true;
    options.headers['Authorization'] = 'Bearer $token';
    options.headers['X-Authorization'] = 'Bearer $token';
    final data = options.data;
    if (data is FormData) options.data = data.clone();
    return _dio.fetch(options);
  }

  Future<String?> _renewedToken(String sentToken) async {
    final current = normalizeBearerToken(await _secureStorage.readToken());
    if (current == null) return null;
    if (current != sentToken) {
      return _renewedFrom == sentToken && _renewedTo == current ? current : null;
    }
    final renew = renewSession;
    if (renew == null) return null;
    return _renewal ??=
        _renew(renew, sentToken).whenComplete(() => _renewal = null);
  }

  Future<String?> _renew(
    Future<String?> Function() renew,
    String sentToken,
  ) async {
    final token = normalizeBearerToken(await renew());
    if (token == null) return null;
    await _secureStorage.writeToken(token);
    _renewedFrom = sentToken;
    _renewedTo = token;
    return token;
  }

  Future<void> _onUnauthorized(RequestOptions options) async {
    final sentToken = _bearerToken(options.headers['Authorization']) ??
        _bearerToken(options.headers['X-Authorization']);
    if (sentToken == null) return;
    final pending = _sessionRejection;
    if (pending != null) return pending;

    final currentToken = normalizeBearerToken(await _secureStorage.readToken());
    if (currentToken == null || currentToken != sentToken) {
      return;
    }
    return _sessionRejection ??= _rejectSession().whenComplete(() {
      _sessionRejection = null;
    });
  }

  /// The backend rejected the token and cannot renew it. The router takes the
  /// cashier to the login screen; no "session expired" message is shown. The token and the session
  /// ids are kept: only a manual log out deletes them.
  Future<void> _rejectSession() async {
    _authSession.markSessionExpired();
    // Queued offline requests would only be rejected again.
    _networkStateManager.clearQueue();
    _networkStateManager.forceLogout();
  }

  static String? _bearerToken(Object? header) {
    if (header is! String) return null;
    const prefix = 'Bearer ';
    if (!header.startsWith(prefix)) return null;
    final token = header.substring(prefix.length).trim();
    return token.isEmpty ? null : token;
  }

  bool _isAuthEndpoint(String path) {
    return path.contains(ApiEndpoints.loginCashier) ||
        path.contains(ApiEndpoints.loginCashier) ;
        // ||
        // path.contains(ApiEndpoints.t);
  }

  // Future<bool> _handleTokenRefresh() {
  //   return _refreshTokenFuture ??= _refreshAccessToken().whenComplete(() {
  //     _refreshTokenFuture = null;
  //   });
  // }
  //
  // Future<bool> _refreshAccessToken() async {
  //   try {
  //     final refreshToken = await _secureStorage.readToken();
  //     if (refreshToken == null) return false;
  //
  //     final response = await _dio.post(
  //       ApiEndpoints.refreshToken,
  //       data: {'refresh_token': refreshToken},
  //       options: Options(headers: {'Authorization': null}),
  //     );
  //
  //     final responseData = _asMap(response.data);
  //     final newAccessToken = responseData['access_token'] as String?;
  //     if (newAccessToken == null) return false;
  //
  //     await _secureStorage.write(AppConstants.tokenKey, newAccessToken);
  //
  //     final newRefreshToken = responseData['refresh_token'] as String?;
  //     if (newRefreshToken != null) {
  //       await _secureStorage.write(AppConstants.refreshTokenKey, newRefreshToken);
  //     }
  //
  //     return true;
  //   } catch (_) {
  //     return false;
  //   }
  // }

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return {};
  }

  Future<Response> _retryRequest(RequestOptions requestOptions) {
    return _dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
      ),
    );
  }
}
