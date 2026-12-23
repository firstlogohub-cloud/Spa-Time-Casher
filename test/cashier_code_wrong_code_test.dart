// A wrong code on the booking confirm screen, on the real API client with a
// fake backend. The backend answers:
//   HTTP 500 {"message":"failed","code":839}
// Code 839 gets its own text in this request only. The word "failed" has no
// translation of its own, because other endpoints use it for other errors.
// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
// ignore: implementation_imports
import 'package:easy_localization/src/localization.dart';
// ignore: implementation_imports
import 'package:easy_localization/src/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/data/repositories/bookings_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_check_cashier_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

import 'support/screen_matrix.dart';

const _messages = {
  'ar': 'الكود غير صحيح، برجاء المحاولة مرة أخرى.',
  'en': 'The code is incorrect. Please try again.',
};

const _wrongCode = {'message': 'failed', 'code': 839};

class _Storage extends Fake implements SecureStorageService {
  @override
  Future<String?> readToken() async => 'jwt-cashier';
}

class _Hive extends Fake implements HiveService {}

class _Backend implements HttpClientAdapter {
  _Backend(this.status, this.body);

  final int status;
  final Map<String, Object?> body;
  final sent = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

BookingsRepositoryImpl _bookings(_Backend backend) {
  final storage = _Storage();
  return BookingsRepositoryImpl(
    BookingsRemoteDatasourceImpl(
      DioApiClient(
        NetworkStateNotifier(),
        storage,
        AuthSessionNotifier(storage, _Hive()),
        httpClientAdapter: backend,
        baseUrl: 'https://cashier.invalid/mdq',
      ),
    ),
  );
}

void _useLanguage(String code) {
  Localization.load(
    Locale(code),
    translations: Translations(CodegenLoader.mapLocales[code]!),
  );
}

void _expectVerificationRequest(_Backend backend, String code) {
  final request = backend.sent.single;
  expect(request.method, 'GET');
  expect(request.path, endsWith(ApiEndpoints.updateOrderCashierCode));
  expect(request.queryParameters, {
    'order_id': 1266,
    'cashier_code': code,
    'status': 5,
  });
  expect(request.data, isNull);
}

Future<String> _failureMessage(_Backend backend) async {
  final result = await _bookings(backend).orderCheckCashierCode(1266, '9999', 5);
  return result.fold((failure) => failure.message, (_) {
    fail('expected a failure');
  });
}

final _detail = TodayOrder.fromJson(const {
  'number': 1266,
  'order_type': 'c',
  'status': 3,
  'date': '2026-11-02',
  'client': 'عبدالرحمن محمد الشهراني',
  'mobile_no': '+966501234567',
  'payment_method': 'c',
  'total': '1250.5',
  'start_time': '14:00:00',
  'end_time': '15:30:00',
});

class _Controller extends BookingsController {
  @override
  BookingsState build() => BookingsState(orderDetails: [_detail]);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  for (final code in const ['ar', 'en']) {
    group('wrong code ($code)', () {
      setUp(() => _useLanguage(code));

      test('HTTP 500 with code 839 shows the message', () async {
        final backend = _Backend(500, _wrongCode);
        expect(await _failureMessage(backend), _messages[code]);
        _expectVerificationRequest(backend, '9999');
      });

      test('code 839 decides, not the word in the message', () async {
        final backend = _Backend(500, {'message': 'other text', 'code': 839});
        expect(await _failureMessage(backend), _messages[code]);
      });

      test('code 839 on HTTP 200 shows the message too', () async {
        final backend = _Backend(200, _wrongCode);
        expect(await _failureMessage(backend), _messages[code]);
      });
    });
  }

  group('everything else keeps its handling', () {
    setUp(() => _useLanguage('ar'));

    test('a correct code still succeeds with the same request', () async {
      final backend = _Backend(200, {'message': 'success', 'code': 840});
      final result = await _bookings(
        backend,
      ).orderCheckCashierCode(1266, '4321', 5);
      expect(result.isRight(), isTrue, reason: '$result');
      _expectVerificationRequest(backend, '4321');
    });

    test('too early still asks for the code after the session', () async {
      final backend = _Backend(200, {
        'message': 'please enter cashier code after session',
        'code': 1000,
      });
      expect(
        await _failureMessage(backend),
        CodegenLoader.mapLocales['ar']!['error_cashier_code_after_session'],
      );
    });

    test('"failed" with another code or none is not translated', () async {
      for (final body in [
        {'message': 'failed'},
        {'message': 'failed', 'code': 838},
      ]) {
        expect(await _failureMessage(_Backend(500, body)), 'failed');
      }
    });

    test('other server errors keep their text', () async {
      expect(
        await _failureMessage(_Backend(500, {'message': 'Server Error'})),
        'Server Error',
      );
    });

    test('code 839 from another endpoint is not translated', () async {
      final result = await _bookings(
        _Backend(500, _wrongCode),
      ).updateOrderStatus(1266, 5);
      expect(
        result.fold((failure) => failure.message, (_) => 'success'),
        'failed',
      );
    });
  });

  forEachScreenCase('a wrong code shows the whole message on the screen', (
    tester,
  ) async {
    final backend = _Backend(500, _wrongCode);
    final container = ProviderContainer(
      overrides: [
        bookingsControllerProvider.overrideWith(_Controller.new),
        updateOrderCheckCashierUseCaseProvider.overrideWithValue(
          UpdateOrderCheckCashierUseCase(_bookings(backend)),
        ),
      ],
    );
    addTearDown(container.dispose);

    applyScreenCase(tester, const Size(375, 812));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'unused-codegen-loader',
          startLocale: caseLocale(const Locale('ar')),
          saveLocale: false,
          assetLoader: const CodegenLoader(),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, child) => MaterialApp(
              locale: context.locale,
              builder: caseTextScale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              home: const Scaffold(body: BookingConfirmBody()),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.enterText(find.byType(TextFormField), '9999');
    await tester.tap(find.byType(CustomElevatedButton).first);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    // The snack bar slides in: it starts on one frame and ends on a later one.
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 750));

    final message = _messages[activeCase!.code]!;
    expect(find.text(message), findsOneWidget);
    expect(find.text('failed'), findsNothing);
    final rect = tester.getRect(find.text(message));
    final screen = tester.getRect(find.byType(Scaffold));
    expect(
      rect.top >= screen.top && rect.bottom <= screen.bottom,
      isTrue,
      reason: 'message at $rect, screen at $screen',
    );
    final paragraph = tester.renderObject<RenderParagraph>(
      find.descendant(of: find.text(message), matching: find.byType(RichText)),
    );
    expect(paragraph.didExceedMaxLines, isFalse);

    // Only the check was sent, nothing updated the booking or the list, and
    // the cashier stays on this screen.
    _expectVerificationRequest(backend, '9999');
    final state = container.read(bookingsControllerProvider);
    expect(state.cashierStatus, NetworkState.error);
    expect(state.orderDetails, [_detail]);
    expect(find.byType(BookingConfirmBody), findsOneWidget);
    await screenShot(tester, 'cashier_code_wrong');
  });

  test('a correct code reaches the success state of the controller', () async {
    final backend = _Backend(200, {'message': 'success', 'code': 840});
    final container = ProviderContainer(
      overrides: [
        bookingsControllerProvider.overrideWith(_Controller.new),
        updateOrderCheckCashierUseCaseProvider.overrideWithValue(
          UpdateOrderCheckCashierUseCase(_bookings(backend)),
        ),
      ],
    );
    addTearDown(container.dispose);
    // The controller disposes itself when nothing is listening.
    container.listen(bookingsControllerProvider, (_, __) {});

    final done = await container
        .read(bookingsControllerProvider.notifier)
        .updateOrderCheckCashierCode(1266, '4321', 5);

    expect(done, isTrue);
    expect(
      container.read(bookingsControllerProvider).cashierStatus,
      NetworkState.success,
    );
    _expectVerificationRequest(backend, '4321');
  });
}
