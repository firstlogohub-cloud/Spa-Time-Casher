import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/service/push/cashier_notification_tap_router.dart';
import 'package:spatime_cashier/core/service/push/cashier_push_target.dart';
import 'package:spatime_cashier/core/service/push/cashier_push_token_registrar.dart';

class RecordedCall {
  RecordedCall(this.url, this.method, this.data);
  final String url;
  final String method;
  final dynamic data;
}

class FakeApiClient implements ApiClient {
  final calls = <RecordedCall>[];
  Map<String, dynamic> Function(String url) respond =
      (_) => {'message': 'token update', 'code': 636};
  Object? throwOnRequest;
  Completer<void>? gate;

  List<RecordedCall> callsTo(String url) => calls.where((c) => c.url == url).toList();

  @override
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  }) async {
    calls.add(RecordedCall(url, method, data));
    if (gate != null) await gate!.future;
    if (throwOnRequest != null) throw throwOnRequest!;
    return BaseResponse<T>.fromJson(respond(url), fromJsonT);
  }

  @override
  Future<void> retryPendingRequests() async {}
}

class MemoryStore implements PushRegistrationStore {
  String? value;
  @override
  Future<String?> read() async => value;
  @override
  Future<void> write(String v) async => value = v;
  @override
  Future<void> delete() async => value = null;
}

String _jwt(DateTime exp) {
  String part(Map<String, dynamic> m) =>
      base64Url.encode(utf8.encode(jsonEncode(m))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.'
      '${part({'exp': exp.millisecondsSinceEpoch ~/ 1000})}.sig';
}

void main() {
  group('payload parsing', () {
    test('new booking / package checkout with order_id opens the booking', () {
      expect(CashierPushTarget.fromData({'order_id': '1294', 'message': 'x'}),
          const BookingTarget(1294));
      expect(CashierPushTarget.fromData({'order_id': 77}),
          const BookingTarget(77));
    });

    test('every quick_request type opens the quick requests list', () {
      for (final type in [
        'quick_request_new',
        'quick_request_paid',
        'quick_request_lost',
        'quick_request_canceled',
      ]) {
        expect(
          CashierPushTarget.fromData({'type': type, 'quick_request_id': '12'}),
          const QuickRequestsTarget(),
          reason: type,
        );
      }
    });

    test('quick request type wins even if an order_id is present', () {
      expect(
        CashierPushTarget.fromData(
            {'type': 'quick_request_paid', 'order_id': '5'}),
        const QuickRequestsTarget(),
      );
    });

    test('nothing to open for missing, zero or invalid order ids', () {
      expect(CashierPushTarget.fromData({}), isNull);
      expect(CashierPushTarget.fromData({'order_id': '0'}), isNull);
      expect(CashierPushTarget.fromData({'order_id': 'abc'}), isNull);
      expect(CashierPushTarget.fromData({'type': 'campaign'}), isNull);
    });

    test('refresh flags', () {
      expect(const BookingTarget(1).refreshesBookings, isTrue);
      expect(const BookingTarget(1).refreshesQuickRequests, isFalse);
      expect(const QuickRequestsTarget().refreshesQuickRequests, isTrue);
      expect(const QuickRequestsTarget().refreshesBookings, isFalse);
    });

    test('data-only new booking text comes from data.message', () {
      final text = notificationText(
          data: {'order_id': '9', 'message': 'حجز جديد رقم #9'});
      expect(text?.title, 'SpaTime');
      expect(text?.body, 'حجز جديد رقم #9');
      expect(notificationText(title: 'T', body: 'B', data: {})?.title, 'T');
      expect(notificationText(data: {'order_id': '9'}), isNull);
    });

    test('tokens are masked in logs', () {
      expect(maskPushToken('abcdefghijklmnop'), '…klmnop');
      expect(maskPushToken(null), '<none>');
      expect(maskPushToken('abc'), '…');
    });
  });

  group('who draws the notification (no duplicates)', () {
    test('Android foreground: app draws every message', () {
      expect(
          shouldShowLocally(
              isAndroid: true, hasNotification: true, inForeground: true),
          isTrue);
      expect(
          shouldShowLocally(
              isAndroid: true, hasNotification: false, inForeground: true),
          isTrue);
    });

    test('Android background: only data-only messages (system shows the rest)',
        () {
      expect(
          shouldShowLocally(
              isAndroid: true, hasNotification: false, inForeground: false),
          isTrue);
      expect(
          shouldShowLocally(
              isAndroid: true, hasNotification: true, inForeground: false),
          isFalse);
    });

    test('iOS: never (system banner, also in foreground)', () {
      for (final fg in [true, false]) {
        for (final n in [true, false]) {
          expect(
              shouldShowLocally(
                  isAndroid: false, hasNotification: n, inForeground: fg),
              isFalse);
        }
      }
    });
  });

  group('session check', () {
    final now = DateTime.utc(2026, 11, 16, 12);
    test('valid JWT gives a session', () {
      final s = CashierPushSession.resolve(
        sessionExpired: false,
        jwt: _jwt(now.add(const Duration(minutes: 30))),
        cashierId: '41',
        now: now,
      );
      expect(s?.cashierId, '41');
    });

    test('no JWT, rejected session or expired JWT gives none', () {
      expect(
          CashierPushSession.resolve(
              sessionExpired: false, jwt: null, cashierId: '1', now: now),
          isNull);
      expect(
          CashierPushSession.resolve(
              sessionExpired: true,
              jwt: _jwt(now.add(const Duration(hours: 1))),
              cashierId: '1',
              now: now),
          isNull);
      expect(
          CashierPushSession.resolve(
              sessionExpired: false,
              jwt: _jwt(now.subtract(const Duration(minutes: 1))),
              cashierId: '1',
              now: now),
          isNull);
    });
  });

  group('token registration and removal', () {
    late FakeApiClient api;
    late MemoryStore store;
    CashierPushSession? session;
    late CashierPushTokenRegistrar registrar;
    late DateTime clock;
    String marker(String id, String token) =>
        '$id|$token|${clock.millisecondsSinceEpoch}';

    CashierPushTokenRegistrar build({String deviceType = 'android'}) =>
        CashierPushTokenRegistrar(
          apiClient: api,
          store: store,
          currentSession: () async => session,
          deviceType: deviceType,
          removeTimeout: const Duration(milliseconds: 200),
          log: (_) {},
          clock: () => clock,
        );

    setUp(() {
      clock = DateTime(2026, 11, 16, 12);
      api = FakeApiClient();
      store = MemoryStore();
      session = const CashierPushSession('41');
      registrar = build();
    });

    test('sends token and device_type to set_cashier_token', () async {
      expect(await registrar.register('tok-A'), isTrue);
      final calls = api.callsTo(ApiEndpoints.setCashierToken);
      expect(calls, hasLength(1));
      expect(calls.single.method, 'POST');
      expect(calls.single.data, {'token': 'tok-A', 'device_type': 'android'});
      expect(ApiEndpoints.setCashierToken, '/end-user/set_cashier_token');
      expect(store.value, marker('41', 'tok-A'));
    });

    test('iOS sends device_type ios', () async {
      registrar = build(deviceType: 'ios');
      await registrar.register('tok-A');
      expect(api.calls.single.data['device_type'], 'ios');
    });

    test('same cashier + token is not sent twice', () async {
      await registrar.register('tok-A');
      await registrar.register('tok-A');
      expect(api.callsTo(ApiEndpoints.setCashierToken), hasLength(1));
    });

    test('concurrent registrations of one token make one request', () async {
      api.gate = Completer<void>();
      final a = registrar.register('tok-A');
      final b = registrar.register('tok-A');
      api.gate!.complete();
      expect(await a, isTrue);
      expect(await b, isTrue);
      expect(api.callsTo(ApiEndpoints.setCashierToken), hasLength(1));
    });

    test('force (after login) sends again', () async {
      await registrar.register('tok-A');
      await registrar.register('tok-A', force: true);
      expect(api.callsTo(ApiEndpoints.setCashierToken), hasLength(2));
    });

    test('another cashier on this device registers again', () async {
      await registrar.register('tok-A');
      session = const CashierPushSession('42');
      await registrar.register('tok-A');
      expect(api.callsTo(ApiEndpoints.setCashierToken), hasLength(2));
      expect(store.value, marker('42', 'tok-A'));
    });

    test('token refresh registers the new token', () async {
      await registrar.register('tok-A');
      await registrar.register('tok-B');
      final calls = api.callsTo(ApiEndpoints.setCashierToken);
      expect(calls.map((c) => c.data['token']), ['tok-A', 'tok-B']);
      expect(store.value, marker('41', 'tok-B'));
    });

    group('app start reconciliation', () {
      int sends() => api.callsTo(ApiEndpoints.setCashierToken).length;

      test('unchanged token accepted recently: no request', () async {
        await registrar.register('tok-A');
        clock = clock.add(const Duration(hours: 23, minutes: 59));
        expect(await registrar.register('tok-A'), isTrue);
        expect(sends(), 1);
      });

      test('changed token: the new one is sent and recorded', () async {
        await registrar.register('tok-A');
        clock = clock.add(const Duration(minutes: 5));
        expect(await registrar.register('tok-B'), isTrue);
        expect(sends(), 2);
        expect(store.value, marker('41', 'tok-B'));
      });

      test('stale record (24 h or older): sent once, then trusted again',
          () async {
        await registrar.register('tok-A');
        clock = clock.add(CashierPushTokenRegistrar.registrationMaxAge);
        await registrar.register('tok-A');
        await registrar.register('tok-A');
        expect(sends(), 2);
        expect(store.value, marker('41', 'tok-A'));
      });

      test('a record from before the time stamp is treated as stale',
          () async {
        store.value = '41|tok-A';
        expect(await registrar.register('tok-A'), isTrue);
        expect(sends(), 1);
        expect(store.value, marker('41', 'tok-A'));
      });

      test('a record dated in the future (clock changed) is stale', () async {
        await registrar.register('tok-A');
        clock = clock.subtract(const Duration(minutes: 1));
        await registrar.register('tok-A');
        expect(sends(), 2);
      });

      test('a garbled record is stale', () async {
        store.value = '41|tok-A|soon';
        await registrar.register('tok-A');
        expect(sends(), 1);
      });

      test('a failed re-send keeps the old record and never removes the '
          'token from the backend', () async {
        await registrar.register('tok-A');
        final old = store.value;
        clock = clock.add(const Duration(days: 2));
        api.throwOnRequest = Exception('offline');
        expect(await registrar.register('tok-A'), isFalse);
        expect(store.value, old);
        expect(api.callsTo(ApiEndpoints.removeCashierToken), isEmpty);
      });
    });

    test('no session (logged out / expired): nothing is sent', () async {
      session = null;
      expect(await registrar.register('tok-A'), isFalse);
      expect(api.calls, isEmpty);
    });

    test('empty token: nothing is sent', () async {
      expect(await registrar.register(null), isFalse);
      expect(await registrar.register('  '), isFalse);
      expect(api.calls, isEmpty);
    });

    test('backend rejection or error is not recorded, so it retries later',
        () async {
      api.respond = (_) => {'message': 'error', 'code': 637};
      expect(await registrar.register('tok-A'), isFalse);
      expect(store.value, isNull);

      api.respond = (_) => {'message': 'token update', 'code': 636};
      api.throwOnRequest = Exception('offline');
      expect(await registrar.register('tok-A'), isFalse);
      expect(store.value, isNull);

      api.throwOnRequest = null;
      expect(await registrar.register('tok-A'), isTrue);
      expect(store.value, marker('41', 'tok-A'));
    });

    test('unregister calls remove_cashier_token and forgets the record',
        () async {
      await registrar.register('tok-A');
      expect(await registrar.unregister(), isTrue);
      final calls = api.callsTo(ApiEndpoints.removeCashierToken);
      expect(calls, hasLength(1));
      expect(calls.single.method, 'POST');
      expect(ApiEndpoints.removeCashierToken, '/end-user/remove_cashier_token');
      expect(store.value, isNull);
    });

    test('unregister without a valid session skips the server call', () async {
      store.value = '41|tok-A';
      session = null;
      expect(await registrar.unregister(), isFalse);
      expect(api.callsTo(ApiEndpoints.removeCashierToken), isEmpty);
      expect(store.value, isNull);
    });

    test('unregister never throws and is time-limited', () async {
      api.throwOnRequest = Exception('500');
      expect(await registrar.unregister(), isFalse);
      api.throwOnRequest = null;
      api.gate = Completer<void>();
      final sw = Stopwatch()..start();
      expect(await registrar.unregister(), isFalse);
      expect(sw.elapsed, lessThan(const Duration(seconds: 2)));
      api.gate!.complete();
    });

    test('backend rejecting removal reports failure (local token kept)',
        () async {
      api.respond = (_) => {'message': 'error', 'code': 637};
      expect(await registrar.unregister(), isFalse);
    });

    test('a registration in flight during log out does not record itself',
        () async {
      api.gate = Completer<void>();
      final pending = registrar.register('tok-A');
      await Future<void>.delayed(Duration.zero);
      final logout = registrar.unregister();
      api.gate!.complete();
      expect(await pending, isFalse);
      await logout;
      expect(store.value, isNull);
    });
  });

  group('tap navigation', () {
    late String? location;
    late bool session;
    late List<CashierPushTarget> opened;
    late CashierNotificationTapRouter router;

    setUp(() {
      location = AppRoutes.home;
      session = true;
      opened = [];
      router = CashierNotificationTapRouter(
        currentLocation: () => location,
        hasSession: () async => session,
        navigate: opened.add,
      );
    });

    test('booking tap opens bookingDetails with order_id', () async {
      await router.onTap('m1', {'order_id': '1294', 'message': 'x'});
      expect(opened, [const BookingTarget(1294)]);
    });

    test('quick request tap opens Home (quick requests list)', () async {
      await router.onTap(
          'm2', {'type': 'quick_request_new', 'quick_request_id': '7'});
      expect(opened, [const QuickRequestsTarget()]);
    });

    test('the same notification is opened once', () async {
      await router.onTap('m1', {'order_id': '5'});
      await router.onTap('m1', {'order_id': '5'});
      expect(opened, hasLength(1));
    });

    test('different notifications for the same booking each open', () async {
      await router.onTap('m1', {'order_id': '5'});
      await router.onTap('m2', {'order_id': '5'});
      expect(opened, hasLength(2));
    });

    test('no session: tap ignored', () async {
      session = false;
      await router.onTap('m1', {'order_id': '5'});
      expect(opened, isEmpty);
    });

    test('on the login screen: tap ignored', () async {
      location = AppRoutes.login;
      await router.onTap('m1', {'order_id': '5'});
      expect(opened, isEmpty);
    });

    test('tap during splash (terminated launch) waits for the home shell',
        () async {
      location = AppRoutes.splash;
      await router.onTap('m1', {'order_id': '5'});
      expect(opened, isEmpty);
      expect(router.hasPending, isTrue);

      location = AppRoutes.home;
      await router.openPending();
      expect(opened, [const BookingTarget(5)]);
      expect(router.hasPending, isFalse);

      await router.openPending();
      expect(opened, hasLength(1));
    });

    test('pending tap is dropped if the session ended meanwhile', () async {
      location = AppRoutes.splash;
      await router.onTap('m1', {'order_id': '5'});
      location = AppRoutes.login;
      session = false;
      await router.openPending();
      expect(opened, isEmpty);
    });

    test('payload with nothing to open is ignored', () async {
      await router.onTap('m1', {'type': 'campaign'});
      expect(opened, isEmpty);
    });

    test('navigation errors are reported, not thrown', () async {
      Object? reported;
      router = CashierNotificationTapRouter(
        currentLocation: () => AppRoutes.home,
        hasSession: () async => true,
        navigate: (_) => throw StateError('router'),
        onError: (e, _) => reported = e,
      );
      await router.onTap('m1', {'order_id': '5'});
      expect(reported, isA<StateError>());
    });
  });
}
