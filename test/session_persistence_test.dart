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
import 'package:spatime_cashier/features/splash/domain/entities/splash_destination.dart';
import 'package:spatime_cashier/features/splash/domain/usecases/resolve_splash_destination_usecase.dart';

class _Storage extends Fake implements SecureStorageService {
  String? token;
  final writes = <String>[];
  @override
  Future<void> writeToken(String value) async {
    writes.add(value);
    token = value;
  }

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
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

typedef _Responder = Future<ResponseBody> Function(RequestOptions options);

ResponseBody _json(int status, Object body) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

class _Adapter implements HttpClientAdapter {
  late _Responder respond;
  final bearers = <String?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    bearers.add(options.headers['Authorization'] as String?);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

String _jwt(DateTime expiry) {
  String part(Map<String, dynamic> json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  final exp = expiry.toUtc().millisecondsSinceEpoch ~/ 1000;
  return '${part({'alg': 'HS256', 'typ': 'JWT'})}'
      '.${part({'iat': exp - 3600, 'exp': exp})}.signature';
}

void main() {
  late _Storage storage;
  late _Hive hive;
  late AuthSessionNotifier session;
  late NetworkStateNotifier network;
  late _Adapter adapter;
  Future<String?> Function()? renew;
  late int renewals;

  Future<ResponseBody> sessionAware(RequestOptions options) async =>
      options.headers['Authorization'] == 'Bearer fresh-token'
      ? _json(200, {'status': true, 'message': 'OK', 'data': {'ok': true}})
      : _json(401, {'status': false, 'code': 'token_expired'});

  DioApiClient client() => DioApiClient(
    network,
    storage,
    session,
    httpClientAdapter: adapter,
    baseUrl: 'https://cashier.invalid/mdq',
    renewSession: renew == null
        ? null
        : () {
            renewals++;
            return renew!();
          },
  );

  Future<Object?> call(DioApiClient api, {String method = 'POST'}) => api
      .request<Map<String, dynamic>>(
        url: ApiEndpoints.getTodayOrder,
        method: method,
        fromJsonT: (j) => j,
      )
      .then<Object?>((r) => r)
      .catchError((Object e) => e);

  /// The backend rejected the token: the cashier is asked to log in again,
  /// but the token and the session ids stay until a manual log out.
  bool askedToLogIn() =>
      storage.token == 'old-token' &&
      hive.values.length == 2 &&
      network.state == NetworkUIStatus.authRequired;

  bool loggedOut() =>
      storage.token == null || network.state == NetworkUIStatus.authRequired;

  setUp(() {
    storage = _Storage()..token = 'old-token';
    hive = _Hive()
      ..values['cashierId'] = '329'
      ..values['centerId'] = '99';
    session = AuthSessionNotifier(storage, hive);
    network = NetworkStateNotifier();
    adapter = _Adapter()..respond = sessionAware;
    renew = null;
    renewals = 0;
  });

  group('app restart', () {
    test('a saved session goes straight to home', () async {
      storage.token = _jwt(DateTime.now().add(const Duration(days: 1)));

      expect(await session.hasValidSession(), isTrue);
      expect(
        await ResolveSplashDestinationUseCase(session)(),
        SplashDestination.home,
      );
    });

    test('a locally expired token is kept and still restored; the backend '
        'decides', () async {
      final expired = _jwt(DateTime.now().subtract(const Duration(hours: 1)));
      storage.token = expired;

      expect(
        await ResolveSplashDestinationUseCase(session)(),
        SplashDestination.home,
      );
      expect(storage.token, expired);
    });
  });

  group('expired access token', () {
    test('is renewed, stored and the request retried once', () async {
      renew = () async => 'fresh-token';

      final result = await call(client());

      expect(result, isNot(isA<AppException>()));
      expect(renewals, 1);
      expect(adapter.bearers, ['Bearer old-token', 'Bearer fresh-token']);
      expect(storage.token, 'fresh-token');
      expect(hive.values['cashierId'], '329');
      expect(network.state, isNot(NetworkUIStatus.authRequired));
    });

    test('a renewed token replaces the stored one without the Bearer '
        'prefix', () async {
      renew = () async => 'Bearer fresh-token';

      await call(client());

      expect(storage.writes, ['fresh-token']);
      expect(storage.token, 'fresh-token');
    });

    test('a token_expired body on HTTP 200 is renewed and retried', () async {
      renew = () async => 'fresh-token';
      adapter.respond = (options) async =>
          options.headers['Authorization'] == 'Bearer fresh-token'
          ? _json(200, {'status': true, 'message': 'OK', 'data': {}})
          : _json(200, {'status': false, 'code': 'token_expired'});

      final result = await call(client());

      expect(result, isNot(isA<AppException>()));
      expect(adapter.bearers.last, 'Bearer fresh-token');
      expect(loggedOut(), isFalse);
    });

    test('is renewed before it expires, without a 401 round trip', () async {
      storage.token = _jwt(DateTime.now().add(const Duration(seconds: 30)));
      renew = () async => 'fresh-token';

      await call(client());

      expect(adapter.bearers, ['Bearer fresh-token']);
      expect(storage.token, 'fresh-token');
    });

    test('a retry that is still rejected asks to log in once, no loop',
        () async {
      renew = () async => 'another-token';

      final result = await call(client());

      expect(result, isA<AppException>());
      expect(renewals, 1);
      expect(adapter.bearers, hasLength(2));
      expect(storage.writes, ['another-token']);
      expect(network.state, NetworkUIStatus.authRequired);
    });
  });

  group('failed renewal', () {
    test('when the backend refuses renewal the cashier is asked to log in',
        () async {
      renew = () async => null;

      final result = await call(client());

      expect(result, isA<AppException>());
      expect(askedToLogIn(), isTrue);
    });

    test('a network failure while renewing keeps the session', () async {
      renew = () async => throw Exception('offline');

      final result = await call(client());

      expect(result, isA<AppException>());
      expect(storage.token, 'old-token');
      expect(network.state, isNot(NetworkUIStatus.authRequired));
    });

    test('without a renewal endpoint a confirmed 401 asks to log in and '
        'keeps the session', () async {
      final result = await call(client());

      expect(result, isA<AppException>());
      expect(askedToLogIn(), isTrue);
      expect(await session.hasValidSession(), isTrue);
      expect(
        await ResolveSplashDestinationUseCase(session)(),
        SplashDestination.home,
        reason: 'an app restart still opens the app',
      );
    });

    for (final code in const [
      'token_invalid',
      'token_blacklisted',
      'user_not_found',
      'user_not_active',
    ]) {
      test('$code asks to log in and keeps the session', () async {
        adapter.respond = (_) async =>
            _json(401, {'status': false, 'code': code});

        await call(client());

        expect(askedToLogIn(), isTrue);
      });
    }
  });

  group('simultaneous 401 responses', () {
    test('share one renewal and are all retried with the new token', () async {
      final gate = Completer<String?>();
      renew = () => gate.future;
      final api = client();

      final calls = [for (var i = 0; i < 4; i++) call(api)];
      while (adapter.bearers.length < 4) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      gate.complete('fresh-token');
      final results = await Future.wait(calls);

      expect(renewals, 1);
      expect(results.whereType<AppException>(), isEmpty);
      expect(
        adapter.bearers.where((b) => b == 'Bearer fresh-token'),
        hasLength(4),
      );
      expect(loggedOut(), isFalse);
    });

    test('ask only once when renewal is unavailable', () async {
      var notified = 0;
      session.addListener(() => notified++);
      final api = client();

      final results = await Future.wait([for (var i = 0; i < 4; i++) call(api)]);

      expect(results, everyElement(isA<AppException>()));
      expect(notified, 1);
      expect(askedToLogIn(), isTrue);
    });

    test('a late 401 after a re-login is neither replayed on the new session '
        'nor signs it out', () async {
      final release = Completer<void>();
      adapter.respond = (options) async {
        if (options.headers['Authorization'] == 'Bearer old-token') {
          await release.future;
        }
        return sessionAware(options);
      };

      final stale = call(client());
      while (adapter.bearers.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      storage.token = 'fresh-token';
      release.complete();
      final result = await stale;

      expect(result, isA<AppException>());
      expect(adapter.bearers, ['Bearer old-token']);
      expect(storage.token, 'fresh-token');
      expect(network.state, isNot(NetworkUIStatus.authRequired));
    });

    test('a 401 that arrives after a renewal finished is retried with the '
        'renewed token without renewing again', () async {
      renew = () async => 'fresh-token';
      final release = Completer<void>();
      var held = false;
      adapter.respond = (options) async {
        if (options.headers['Authorization'] == 'Bearer old-token' && !held) {
          held = true;
          await release.future;
        }
        return sessionAware(options);
      };
      final api = client();

      final late = call(api);
      while (adapter.bearers.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      final first = await call(api);
      release.complete();
      final result = await late;

      expect(first, isNot(isA<AppException>()));
      expect(result, isNot(isA<AppException>()));
      expect(renewals, 1);
      expect(adapter.bearers.last, 'Bearer fresh-token');
      expect(loggedOut(), isFalse);
    });
  });

  group('temporary failures', () {
    for (final status in [500, 502, 503, 504]) {
      test('HTTP $status keeps the session', () async {
        adapter.respond = (_) async => _json(status, {'message': 'down'});

        final result = await call(client());

        expect(result, isA<AppException>());
        expect(storage.token, 'old-token');
        expect(network.state, isNot(NetworkUIStatus.authRequired));
      });
    }

    for (final type in [
      DioExceptionType.connectionError,
      DioExceptionType.connectionTimeout,
      DioExceptionType.receiveTimeout,
      DioExceptionType.sendTimeout,
    ]) {
      test('$type keeps the session', () async {
        adapter.respond = (options) async =>
            throw DioException(requestOptions: options, type: type);

        final result = await call(client());

        expect(result, isA<AppException>());
        expect(storage.token, 'old-token');
        expect(network.state, isNot(NetworkUIStatus.authRequired));
      });
    }

    for (final (name, body) in <(String, Map<String, Object>)>[
      // The header did not reach PHP: a hosting problem, not the session.
      ('token_absent', {'status': false, 'code': 'token_absent'}),
      ('token_not_provided', {'status': false, 'code': 'token_not_provided'}),
      ('token_not_for_center', {'status': false, 'code': 'token_not_for_center'}),
      ('no code', {'status': false, 'message': 'Unauthenticated'}),
    ]) {
      test('a 401 with $name keeps the session and asks nothing', () async {
        adapter.respond = (_) async => _json(401, body);

        final result = await call(client());

        expect(result, isA<AppException>());
        expect(storage.token, 'old-token');
        expect(hive.values, hasLength(2));
        expect(network.state, isNot(NetworkUIStatus.authRequired));
      });
    }

    test('a 403 that is not a session code keeps the session', () async {
      adapter.respond = (_) async =>
          _json(403, {'status': false, 'code': 'not_your_center'});

      await call(client());

      expect(storage.token, 'old-token');
      expect(network.state, isNot(NetworkUIStatus.authRequired));
    });
  });

  group('explicit logout', () {
    test('clears the token and session ids and notifies the router', () async {
      var notified = 0;
      session.addListener(() => notified++);

      await session.signOut();

      expect(storage.token, isNull);
      expect(hive.values, isEmpty);
      expect(notified, 1);
      expect(await session.hasValidSession(), isFalse);
      expect(
        await ResolveSplashDestinationUseCase(session)(),
        SplashDestination.login,
      );
    });
  });
}
