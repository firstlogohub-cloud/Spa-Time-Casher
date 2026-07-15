import 'package:dio/dio.dart';

import '../../auth/auth_session_notifier.dart';
import '../../constants/api_endpoints.dart';
import '../../constants/app_constants.dart';
import '../../service/secure_storage_service.dart';
import '../network_state_manager.dart';

class MainNetworkInterceptor extends Interceptor {
  final Dio _dio;
  final NetworkStateNotifier _networkStateManager;
  final SecureStorageService _secureStorage;
  final AuthSessionNotifier _authSession;

  Future<bool>? _refreshTokenFuture;

  MainNetworkInterceptor(
    this._dio,
    this._networkStateManager,
    this._secureStorage,
    this._authSession,
  );

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (!_isAuthEndpoint(options.path)) {
      final token = await _secureStorage.readToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        (err.error?.toString().contains('SocketException') ?? false)) {
      _networkStateManager.addFailedRequest(err.requestOptions, handler);
      _networkStateManager.setConnectionLost();
      return;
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
