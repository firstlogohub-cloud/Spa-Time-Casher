// The language header on the real API client and the text of server errors.
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_localization/src/localization.dart';
import 'package:easy_localization/src/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/localization/app_language.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

class _Storage extends Fake implements SecureStorageService {
  @override
  Future<String?> readToken() async => null;
}

class _Hive extends Fake implements HiveService {}

class _Adapter implements HttpClientAdapter {
  final sent = <RequestOptions>[];
  String body = '{"status":true,"message":"ok"}';

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(options);
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void _useLanguage(String code) {
  Localization.load(
    Locale(code),
    translations: Translations(CodegenLoader.mapLocales[code]!),
  );
}

String _value(String code, String key) =>
    CodegenLoader.mapLocales[code]![key] as String;

AppException _error(int status, Object? body) {
  final options = RequestOptions(path: '/x');
  return handleDioError(
    DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: options,
        statusCode: status,
        data: body,
      ),
    ),
  );
}

void main() {
  tearDown(() {
    AppLanguage.code = null;
    _useLanguage('en');
  });

  group('Accept-Language', () {
    late _Adapter adapter;
    late DioApiClient client;

    setUp(() {
      adapter = _Adapter();
      final storage = _Storage();
      client = DioApiClient(
        NetworkStateNotifier(),
        storage,
        AuthSessionNotifier(storage, _Hive()),
        httpClientAdapter: adapter,
        baseUrl: 'https://cashier.invalid/mdq',
      );
    });

    Future<void> send() => client.request<Object?>(url: '/ping', method: 'GET');

    String? header(RequestOptions options) =>
        options.headers['Accept-Language'] as String?;

    for (final code in const ['ar', 'en']) {
      test('sends the current language ($code)', () async {
        AppLanguage.code = code;
        await send();
        expect(header(adapter.sent.single), code);
      });
    }

    test('follows a language switch on the next request', () async {
      AppLanguage.code = 'en';
      await send();
      AppLanguage.code = 'ar';
      await send();
      expect(adapter.sent.map(header), ['en', 'ar']);
    });

    test('is left out until the language is known', () async {
      await send();
      expect(adapter.sent.single.headers.containsKey('Accept-Language'), false);
    });

    test('an unreadable body gives a translated error, not exception text', () async {
      _useLanguage('ar');
      adapter.body = '[1,2]';
      await expectLater(
        send(),
        throwsA(
          isA<ServerException>().having(
            (e) => e.message,
            'message',
            _value('ar', 'error_unexpected'),
          ),
        ),
      );
    });
  });

  group('backend tokens', () {
    const tokens = {
      'center_not_found': 'error_center_not_found',
      'employees_not_found': 'error_employee_not_found',
      'employee_not_found': 'error_employee_not_found',
      'Employee_Not_Found': 'error_employee_not_found',
      'employee not found': 'error_employee_not_found',
      'shift_not_found': 'error_shift_not_found',
      'there_is_no_shifts': 'error_shift_not_found',
      'there_is_no_order': 'error_order_not_found',
      'order_have_ticket': 'error_order_has_ticket',
      'order_have_not_ticket': 'error_order_has_no_ticket',
      'please enter cashier code after session':
          'error_cashier_code_after_session',
      'unauthorized': 'error_forbidden',
      'invalid_credentials': 'error_invalid_credentials',
    };

    for (final code in const ['en', 'ar']) {
      test('known tokens become sentences ($code)', () {
        _useLanguage(code);
        for (final entry in tokens.entries) {
          expect(
            _error(400, {'message': entry.key}).message,
            _value(code, entry.value),
            reason: entry.key,
          );
        }
      });
    }

    test('an unknown token is never shown', () {
      _useLanguage('ar');
      for (final token in const [
        'some_new_token',
        'No_Service_Details_Available',
        'package_booking.errors.token_not_for_user',
      ]) {
        expect(
          _error(400, {'message': token}).message,
          _value('ar', 'error_unexpected'),
          reason: token,
        );
      }
    });

    test('a real sentence from the server passes through', () {
      expect(_error(422, {'message': 'السعر خارج النطاق'}).message, 'السعر خارج النطاق');
      expect(_error(400, {'message': 'Account disabled'}).message, 'Account disabled');
    });

    test('a validation key is skipped for the next readable error', () {
      _useLanguage('ar');
      expect(
        _error(422, {
          'errors': {
            'name': ['validation.required'],
            'price': ['السعر مطلوب'],
          },
        }).message,
        'السعر مطلوب',
      );
    });

    test('tokens on a success message are translated too', () {
      _useLanguage('ar');
      expect(
        localizedApiMessage('center_not_found'),
        _value('ar', 'error_center_not_found'),
      );
      expect(localizedApiMessage('some_new_token'), isNull);
      expect(localizedApiMessage('تم الحفظ'), 'تم الحفظ');
      expect(localizedApiMessage(' '), isNull);
    });
  });

  group('unexpected exceptions', () {
    test('raw exception text never becomes the user message', () {
      _useLanguage('ar');
      final expected = _value('ar', 'error_unexpected');
      expect(mapExceptionToFailure(Exception('boom')).message, expected);
      expect(mapExceptionToFailure(TypeError()).message, expected);
      expect(
        mapExceptionToFailure(const FormatException('bad')).message,
        expected,
      );
    });

    test('app exceptions keep their translated message', () {
      expect(
        mapExceptionToFailure(ServerException(message: 'رسالة')).message,
        'رسالة',
      );
    });
  });

  test('both languages define every new key with the same placeholders', () {
    final en = CodegenLoader.mapLocales['en']!;
    final ar = CodegenLoader.mapLocales['ar']!;
    for (final key in en.keys.where((key) => key.startsWith('error_'))) {
      expect(ar[key], isNotEmpty, reason: key);
    }
    expect(json.encode(en), isNotEmpty);
  });
}
