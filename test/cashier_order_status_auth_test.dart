// Cashier token end to end: login_cashier -> secure storage -> headers of
// update_order_status, and what the app does with each kind of 401.
//
// Real backend (spa-timenew): update_order_status answered a cashier's
// request with
//   401 {"status":false,"code":"token_not_for_user",
//        "message":"package_booking.errors.token_not_for_user"}
// and the same code is what the backend returns when a cashier token hits a
// customer-guarded route. These tests pin that the app sends the cashier's
// own, current token, and that this response is NOT treated as an expired
// session (no sign-out, no retry with the same token).
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/data/repositories/bookings_repository_impl.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

class _Storage extends Fake implements SecureStorageService {
  String? token;
  @override
  Future<void> writeToken(String value) async => token = value;
  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> deleteToken() async => token = null;
  @override
  Future<void> clearAll() async => token = null;
}

class _Hive extends Fake implements HiveService {
  final values = <String, String>{};
  @override
  Future<void> writeCashierId(String value) async => values['cashierId'] = value;
  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

class _Sent {
  final String path;
  final String? authorization;
  final String? xAuthorization;
  _Sent(this.path, this.authorization, this.xAuthorization);
}

ResponseBody _json(int status, Object body) => ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );

/// A fake backend: login_cashier issues [loginToken]; update_order_status
/// answers with [orderStatusReply].
class _Backend implements HttpClientAdapter {
  final sent = <_Sent>[];
  String loginToken = 'jwt-cashier-A';
  ResponseBody Function() orderStatusReply = () => _json(200, {
        'status': true,
        'code': 1,
        'message': 'order_status_updated',
        'data': {'message': 'order_status_updated'},
      });

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(_Sent(
      options.path,
      options.headers['Authorization'] as String?,
      options.headers['X-Authorization'] as String?,
    ));
    if (options.path.endsWith(ApiEndpoints.loginCashier)) {
      return _json(200, {
        'status': true,
        'code': 1,
        'message': 'OK',
        'data': {
          'center': [
            {'id': 278}
          ],
          'cashier': [
            {'id': 329}
          ],
          'token': loginToken,
        },
      });
    }
    if (options.path.endsWith(ApiEndpoints.updateOrderStatus)) {
      return orderStatusReply();
    }
    return _json(404, {'status': false, 'message': 'not found'});
  }

  @override
  void close({bool force = false}) {}

  List<_Sent> to(String endpoint) =>
      sent.where((s) => s.path.endsWith(endpoint)).toList();
}

void main() {
  late _Storage storage;
  late _Hive hive;
  late AuthSessionNotifier session;
  late NetworkStateNotifier network;
  late _Backend backend;
  late DioApiClient api;
  late AuthRepositoryImpl auth;
  late BookingsRepositoryImpl bookings;

  setUp(() {
    storage = _Storage();
    hive = _Hive();
    session = AuthSessionNotifier(storage, hive);
    network = NetworkStateNotifier();
    backend = _Backend();
    api = DioApiClient(
      network,
      storage,
      session,
      httpClientAdapter: backend,
      baseUrl: 'https://cashier.invalid/mdq',
    );
    auth = AuthRepositoryImpl(
      AuthRemoteDataSourceImpl(api),
      storage,
      hive,
      session,
    );
    bookings = BookingsRepositoryImpl(BookingsRemoteDatasourceImpl(api));
  });

  Future<void> login({String token = 'jwt-cashier-A'}) async {
    backend.loginToken = token;
    final result = await auth.login(username: 'cashier', password: 'secret');
    expect(result.isRight(), isTrue, reason: '$result');
  }

  bool signedOut() =>
      storage.token == null || network.state == NetworkUIStatus.authRequired;

  test('login_cashier stores the cashier token without a Bearer prefix and '
      'sends no token itself', () async {
    storage.token = 'stale-token-from-before';
    backend.loginToken = 'Bearer jwt-cashier-A';

    await login(token: 'Bearer jwt-cashier-A');

    expect(storage.token, 'jwt-cashier-A');
    expect(hive.values, {'centerId': '278', 'cashierId': '329'});
    final loginCall = backend.to(ApiEndpoints.loginCashier).single;
    expect(loginCall.authorization, isNull);
    expect(loginCall.xAuthorization, isNull);
  });

  test('update_order_status carries the cashier token in Authorization and '
      'X-Authorization', () async {
    await login();

    final result = await bookings.updateOrderStatus(1271, 3);

    expect(result.isRight(), isTrue, reason: '$result');
    final call = backend.to(ApiEndpoints.updateOrderStatus).single;
    expect(call.authorization, 'Bearer jwt-cashier-A');
    expect(call.xAuthorization, 'Bearer jwt-cashier-A');
  });

  group('401 token_not_for_user on update_order_status', () {
    setUp(() {
      backend.orderStatusReply = () => _json(401, {
            'status': false,
            'code': 'token_not_for_user',
            'message': 'package_booking.errors.token_not_for_user',
          });
    });

    test('keeps the cashier signed in and does not retry', () async {
      await login();

      final result = await bookings.updateOrderStatus(1271, 3);

      expect(result.isLeft(), isTrue);
      expect(backend.to(ApiEndpoints.updateOrderStatus), hasLength(1),
          reason: 'the same token must not be resent');
      expect(signedOut(), isFalse);
      expect(storage.token, 'jwt-cashier-A');
      expect(hive.values['cashierId'], '329');
    });

    test('is reported as a permission error with a readable message, not '
        'as an expired session', () async {
      await login();

      final failure =
          (await bookings.updateOrderStatus(1271, 3)).fold((f) => f, (_) => null);

      expect(failure, isA<ForbiddenFailure>());
      expect(failure!.errorCode, 'token_not_for_user');
      expect(failure.message, LocaleKeys.account_not_allowed_for_action);
      expect(failure.message,
          isNot(contains('package_booking.errors')));
    });

    test('token_not_for_center (customer token on a center route) is handled '
        'the same way', () async {
      backend.orderStatusReply = () => _json(401, {
            'status': false,
            'code': 'token_not_for_center',
            'message': 'package_booking.errors.token_not_for_center',
          });
      await login();

      await bookings.updateOrderStatus(1271, 3);

      expect(signedOut(), isFalse);
      expect(backend.to(ApiEndpoints.updateOrderStatus), hasLength(1));
    });
  });

  test('an expired token (401 token_expired) asks to log in once, keeps '
      'the session, without retrying', () async {
    backend.orderStatusReply = () => _json(401, {
          'status': false,
          'code': 'token_expired',
          'message': 'Token expired',
        });
    await login();

    final failure =
        (await bookings.updateOrderStatus(1271, 3)).fold((f) => f, (_) => null);

    expect(failure, isA<UnauthorizedFailure>());
    expect(backend.to(ApiEndpoints.updateOrderStatus), hasLength(1));
    expect(storage.token, isNotNull);
    expect(network.state, NetworkUIStatus.authRequired);
    expect(hive.values, isNotEmpty);
  });

  test('switching accounts: after cashier B logs in, requests carry B\'s '
      'token and never A\'s', () async {
    await login(token: 'jwt-cashier-A');
    await bookings.updateOrderStatus(1, 3);

    await session.signOut();
    await login(token: 'jwt-cashier-B');
    await bookings.updateOrderStatus(2, 3);

    final calls = backend.to(ApiEndpoints.updateOrderStatus);
    expect(calls.map((c) => c.authorization),
        ['Bearer jwt-cashier-A', 'Bearer jwt-cashier-B']);
    expect(calls.last.xAuthorization, 'Bearer jwt-cashier-B');
  });

  test('switching accounts without a logout in between still uses the new '
      'token on the very next request', () async {
    await login(token: 'jwt-cashier-A');
    await login(token: 'jwt-cashier-B');

    await bookings.updateOrderStatus(2, 3);

    expect(backend.to(ApiEndpoints.updateOrderStatus).single.authorization,
        'Bearer jwt-cashier-B');
  });

  test('handleDioError hides untranslated backend keys and surfaces the '
      'first Laravel validation error', () {
    DioException bad(int status, Object body) => DioException(
          requestOptions: RequestOptions(path: '/x'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/x'),
            statusCode: status,
            data: body,
          ),
        );

    final validation = handleDioError(bad(422, {
      'message': 'validation.failed',
      'errors': {
        'schedule': ['The schedule overlaps an existing booking.'],
      },
    }));
    expect(validation, isA<ValidationException>());
    expect(validation.message, 'The schedule overlaps an existing booking.');

    final server = handleDioError(bad(500, {'message': 'Server Error'}));
    expect(server, isA<InternalServerException>());
  });
}
