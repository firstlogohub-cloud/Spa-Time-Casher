import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';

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
  String? readCashierId() => values['cashierId'];
  @override
  int? readCashierIdAsInt() => int.tryParse(values['cashierId'] ?? '');
  @override
  Future<void> writeCashierId(String value) async => values['cashierId'] = value;
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  String? readCenterId() => values['centerId'];
  @override
  int? readCenterIdAsInt() => int.tryParse(values['centerId'] ?? '');
  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

enum _Mode { ok, offline, unauthorized, forbiddenExpired, forbidden }

class _Adapter implements HttpClientAdapter {
  _Mode mode = _Mode.ok;

  final sent = <RequestOptions>[];

  Completer<void>? gate;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(options);
    if (gate != null) await gate!.future;
    switch (mode) {
      case _Mode.offline:
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'SocketException: offline',
        );
      case _Mode.unauthorized:
        return ResponseBody.fromString(
          // What CashierJwtAuth answers for an expired token.
          jsonEncode({
            'status': false,
            'code': 'token_expired',
            'message': 'Unauthenticated',
          }),
          401,
          headers: {Headers.contentTypeHeader: [Headers.jsonContentType]},
        );
      case _Mode.forbiddenExpired:
        return ResponseBody.fromString(
          jsonEncode({'status': false, 'code': 'token_expired', 'message': 'Session expired'}),
          403,
          headers: {Headers.contentTypeHeader: [Headers.jsonContentType]},
        );
      case _Mode.forbidden:
        return ResponseBody.fromString(
          jsonEncode({'status': false, 'code': 'not_your_center', 'message': 'ليس لديك صلاحية'}),
          403,
          headers: {Headers.contentTypeHeader: [Headers.jsonContentType]},
        );
      case _Mode.ok:
        return ResponseBody.fromString(
          jsonEncode({'status': true, 'message': 'OK', 'data': {'ok': true}}),
          200,
          headers: {Headers.contentTypeHeader: [Headers.jsonContentType]},
        );
    }
  }

  @override
  void close({bool force = false}) {}

  Iterable<RequestOptions> to(String path) =>
      sent.where((o) => o.path == path);
}

void main() {
  late _Storage storage;
  late _Hive hive;
  late AuthSessionNotifier session;
  late NetworkStateNotifier network;
  late _Adapter adapter;
  late DioApiClient client;
  late int sessionNotifications;

  Future<void> login(String token, int cashierId) async {
    await session.clearSessionIds();
    await storage.writeToken(token);
    await hive.writeCashierId('$cashierId');
    await hive.writeCenterId('99');
    await session.onLoginSuccess();
  }

  Future<Object?> get(String url, int cashierId) => client
      .request<Map<String, dynamic>>(
        url: url,
        method: 'GET',
        queryParameters: {'cashier_id': cashierId},
        fromJsonT: (j) => j,
      )
      .then<Object?>((r) => r)
      .catchError((Object e) => e);

  Future<Object?> post(String url, int cashierId) => client
      .request<Map<String, dynamic>>(
        url: url,
        method: 'POST',
        queryParameters: {'cashier_id': cashierId},
        data: {'price': 250, 'employee_id': 335, 'starts_at': '2026-11-02 10:30'},
        fromJsonT: (j) => j,
      )
      .then<Object?>((r) => r)
      .catchError((Object e) => e);

  String? bearer(RequestOptions o) => o.headers['Authorization'] as String?;

  setUp(() async {
    storage = _Storage();
    hive = _Hive();
    session = AuthSessionNotifier(storage, hive);
    sessionNotifications = 0;
    session.addListener(() => sessionNotifications++);
    network = NetworkStateNotifier();
    adapter = _Adapter();
    client = DioApiClient(
      network,
      storage,
      session,
      httpClientAdapter: adapter,
      baseUrl: 'https://cashier.invalid/mdq',
    );
    await login('token-A', 329);
    sessionNotifications = 0;
  });

  final list = ApiEndpoints.quickRequests;
  final offers = ApiEndpoints.quickRequestOffers(151);
  final accept = ApiEndpoints.quickRequestAccept(151);
  final reject = ApiEndpoints.quickRequestReject(151);

  group('automatic retry', () {
    test('a GET that fails offline is queued and replayed once', () async {
      adapter.mode = _Mode.offline;
      final pending = get(list, 329);
      await pumpEventQueue();
      expect(network.pendingRequestsCount, 1);
      expect(network.state, NetworkUIStatus.connectionLost);

      adapter.mode = _Mode.ok;
      await client.retryPendingRequests();
      final result = await pending;
      expect(result, isNot(isA<Exception>()));
      expect(adapter.to(list), hasLength(2));
      expect(network.pendingRequestsCount, 0);
      expect(network.state, NetworkUIStatus.stable);
    });

    for (final entry in {'offers': offers, 'accept': accept, 'reject': reject}
        .entries) {
      test('POST ${entry.key} that fails offline is never queued or '
          'replayed, and the caller gets the error', () async {
        adapter.mode = _Mode.offline;
        final result = await post(entry.value, 329);
        expect(result, isA<AppException>(),
            reason: 'the caller must learn the write did not go through');
        expect(network.pendingRequestsCount, 0);

        adapter.mode = _Mode.ok;
        await client.retryPendingRequests();
        expect(adapter.to(entry.value), hasLength(1),
            reason: 'a non-idempotent write is sent at most once');
      });
    }

    test('a replay carries the CURRENT token, not the one it was first '
        'sent with', () async {
      adapter.mode = _Mode.offline;
      final pending = get(list, 329);
      await pumpEventQueue();
      expect(bearer(adapter.sent.single), 'Bearer token-A');

      storage.token = 'token-A2';
      adapter.mode = _Mode.ok;
      await client.retryPendingRequests();
      await pending;
      expect(bearer(adapter.sent.last), 'Bearer token-A2');
      expect(adapter.sent.last.headers['X-Authorization'], 'Bearer token-A2');
    });

    test('a replay that fails offline again is not queued a second time',
        () async {
      adapter.mode = _Mode.offline;
      final pending = get(list, 329);
      await pumpEventQueue();
      await client.retryPendingRequests();
      expect(await pending, isA<AppException>());
      expect(network.pendingRequestsCount, 0);
      expect(adapter.to(list), hasLength(2));
    });
  });

  group('session changes clear the retry queue', () {
    test('logout rejects the pending requests and nothing is replayed',
        () async {
      adapter.mode = _Mode.offline;
      final pending = get(list, 329);
      await pumpEventQueue();
      expect(network.pendingRequestsCount, 1);

      await session.signOut();
      expect(network.pendingRequestsCount, 0);
      expect(await pending.timeout(const Duration(seconds: 1)),
          isA<AppException>());

      adapter.mode = _Mode.ok;
      await client.retryPendingRequests();
      expect(adapter.to(list), hasLength(1));
    });

    test('cashier A logs out, cashier B logs in: nothing of A is replayed '
        'with A\'s token or cashier_id', () async {
      adapter.mode = _Mode.offline;
      final pendingA = get(list, 329);
      await pumpEventQueue();

      await session.signOut();
      expect(hive.readCashierId(), isNull);
      expect(hive.readCenterId(), isNull);
      expect(storage.token, isNull);
      await login('token-B', 400);

      adapter.mode = _Mode.ok;
      await client.retryPendingRequests();
      expect(await pendingA, isA<AppException>());

      await get(list, hive.readCashierIdAsInt()!);
      final afterLogout = adapter.sent.skip(1).toList();
      expect(afterLogout, hasLength(1));
      expect(bearer(afterLogout.single), 'Bearer token-B');
      expect(afterLogout.single.queryParameters['cashier_id'], 400);
      expect(
        adapter.sent.where((o) =>
            o.queryParameters['cashier_id'] == 329 &&
            bearer(o) == 'Bearer token-B'),
        isEmpty,
      );
    });

    test('a new login also drops requests queued before it', () async {
      adapter.mode = _Mode.offline;
      final pending = get(list, 329);
      await pumpEventQueue();
      await login('token-B', 400);
      expect(network.pendingRequestsCount, 0);
      expect(await pending, isA<AppException>());
    });
  });

  group('401', () {
    test('during polling: session and ids are kept, the queue is dropped, '
        'login is requested once, and the caller still sees the 401', () async {
      adapter.mode = _Mode.offline;
      final queued = get(ApiEndpoints.quickRequestDetails(151), 329);
      await pumpEventQueue();
      expect(network.pendingRequestsCount, 1);

      adapter.mode = _Mode.unauthorized;
      final result = await get(list, 329);

      expect(result, isA<UnauthorizedException>(),
          reason: 'the 401 is not swallowed');
      expect(storage.token, 'token-A');
      expect(hive.readCashierIdAsInt(), 329);
      expect(network.pendingRequestsCount, 0);
      expect(await queued, isA<AppException>());
      expect(await session.hasValidSession(), isTrue,
          reason: 'only a manual log out ends the session');
      expect(sessionNotifications, 1);
      expect(network.state, NetworkUIStatus.authRequired);
    });

    test('quick requests: a 403 naming the session (token_expired) asks to '
        'log in and keeps the token', () async {
      adapter.mode = _Mode.forbiddenExpired;
      expect(await get(list, 329), isA<ForbiddenException>());
      expect(storage.token, 'token-A');
      expect(sessionNotifications, 1);
      expect(network.state, NetworkUIStatus.authRequired);
    });

    test('quick requests: any other 403 keeps the session and the server '
        'message', () async {
      adapter.mode = _Mode.forbidden;
      final result = await get(list, 329);
      expect(result, isA<ForbiddenException>());
      expect((result as ForbiddenException).message, 'ليس لديك صلاحية');
      expect(storage.token, 'token-A');
      expect(sessionNotifications, 0);
    });

    test('other modules: a 403 with token_expired is unchanged (no sign-out)',
        () async {
      adapter.mode = _Mode.forbiddenExpired;
      expect(await get('/end-user/get_cashier_orders', 329),
          isA<ForbiddenException>());
      expect(storage.token, 'token-A');
      expect(sessionNotifications, 0);
    });

    test('several 401s at once ask to log in only once', () async {
      adapter
        ..mode = _Mode.unauthorized
        ..gate = Completer<void>();
      final calls = [for (var i = 0; i < 4; i++) get(list, 329)];
      await pumpEventQueue();
      adapter.gate!.complete();
      final results = await Future.wait(calls);

      expect(results, everyElement(isA<UnauthorizedException>()));
      expect(sessionNotifications, 1, reason: 'one prompt');
      expect(storage.token, 'token-A');
    });

    test('a late 401 for cashier A does not log out cashier B', () async {
      adapter
        ..mode = _Mode.unauthorized
        ..gate = Completer<void>();
      final lateA = get(list, 329);
      await pumpEventQueue();

      await session.signOut();
      await login('token-B', 400);
      sessionNotifications = 0;
      adapter.gate!.complete();

      expect(await lateA, isA<UnauthorizedException>());
      expect(storage.token, 'token-B');
      expect(hive.readCashierIdAsInt(), 400);
      expect(sessionNotifications, 0);
      expect(network.state, isNot(NetworkUIStatus.authRequired));
    });

    test('a 401 from login_cashier is a login failure, not a logout',
        () async {
      adapter.mode = _Mode.unauthorized;
      final result = await client
          .request<Map<String, dynamic>>(
            url: ApiEndpoints.loginCashier,
            method: 'POST',
            data: {'username': 'x', 'password': 'y'},
            fromJsonT: (j) => j,
          )
          .then<Object?>((r) => r)
          .catchError((Object e) => e);
      expect(result, isA<UnauthorizedException>());
      expect(storage.token, 'token-A');
      expect(sessionNotifications, 0);
    });
  });
}
