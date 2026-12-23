import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/network/interceptors/main_network_interceptor.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';

class _MockSecureStorage extends Mock implements SecureStorageService {}

class _MockSession extends Mock implements AuthSessionNotifier {}

class _CapturingAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      '{"status":true,"data":{}}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _MockSecureStorage storage;
  late _CapturingAdapter adapter;
  late Dio dio;

  setUp(() {
    storage = _MockSecureStorage();
    adapter = _CapturingAdapter();
    dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/mdq'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      MainNetworkInterceptor(
        dio,
        NetworkStateNotifier(),
        storage,
        _MockSession(),
      ),
    );
  });

  final quickRequestPaths = {
    '06 list': ApiEndpoints.quickRequests,
    '07 details': ApiEndpoints.quickRequestDetails(106),
    '08 specialists': ApiEndpoints.quickRequestSpecialists(106),
    '09 offers': ApiEndpoints.quickRequestOffers(106),
    '12 accept': ApiEndpoints.quickRequestAccept(106),
  };

  for (final entry in quickRequestPaths.entries) {
    test('${entry.key} sends the JWT as Authorization and X-Authorization',
        () async {
      when(() => storage.readToken()).thenAnswer((_) async => 'jwt-1');

      await dio.get<dynamic>(entry.value);

      final headers = adapter.requests.single.headers;
      expect(headers['Authorization'], 'Bearer jwt-1');
      expect(headers['X-Authorization'], 'Bearer jwt-1');
    });
  }

  test('login_cashier gets no token headers', () async {
    when(() => storage.readToken()).thenAnswer((_) async => 'old-jwt');

    await dio.post<dynamic>(ApiEndpoints.loginCashier);

    final headers = adapter.requests.single.headers;
    expect(headers.containsKey('Authorization'), isFalse);
    expect(headers.containsKey('X-Authorization'), isFalse);
  });

  for (final token in [null, '']) {
    test('no stored token (${token ?? 'null'}) sends no token headers',
        () async {
      when(() => storage.readToken()).thenAnswer((_) async => token);

      await dio.get<dynamic>(ApiEndpoints.quickRequests);

      final headers = adapter.requests.single.headers;
      expect(headers.containsKey('Authorization'), isFalse);
      expect(headers.containsKey('X-Authorization'), isFalse);
    });
  }
}
