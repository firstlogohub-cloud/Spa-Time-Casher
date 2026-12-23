// The Save button on the cashier's booking confirm screen. Every message it
// can show must be readable in full, and the request must not change.
// Overflow errors are not filtered: any overflow fails the test.
// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_check_cashier_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

import 'support/screen_matrix.dart';

final _detail = TodayOrder.fromJson(const {
  'number': 1266,
  'order_type': 'c',
  'status': 3,
  'date': '2026-11-02',
  'client': 'عبدالرحمن محمد الشهراني',
  'mobile_no': '+966501234567',
  'payment_method': 'c',
  'total': '1250.5',
  'start_time': '2026-11-02 14:00:00',
  'end_time': '2026-11-02 15:30:00',
});

final _service = TodayOrder.fromJson(const {
  'number': 1266,
  'services': {
    'id': 1,
    'name': {'ar': 'مساج الجسم الكامل بالزيوت', 'en': 'Full body oil massage'},
  },
  'employees': {
    'id': 2,
    'name': {'ar': 'خالد عبدالله', 'en': 'Khaled Abdullah'},
  },
  'start_time': '14:00:00',
  'end_time': '15:30:00',
});

class _Bookings extends BookingsController {
  _Bookings(this.services);
  final int services;

  @override
  BookingsState build() => BookingsState(
    orderDetails: [_detail, for (var i = 0; i < services; i++) _service],
  );
}

class _Call {
  const _Call(this.orderId, this.code, this.status);
  final int orderId;
  final String code;
  final int status;
}

Map<String, dynamic> _translations(String code) =>
    jsonDecode(File('assets/translations/$code.json').readAsStringSync())
        as Map<String, dynamic>;

String _value(String code, String key) => _translations(code)[key] as String;

Future<void> _pump(
  WidgetTester tester, {
  required Either<Failure, SuccessMessageModel> Function(_Call) answer,
  required List<_Call> calls,
  int services = 0,
}) async {
  applyScreenCase(tester, const Size(375, 812));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        bookingsControllerProvider.overrideWith(() => _Bookings(services)),
        updateOrderCheckCashierUseCaseProvider.overrideWithValue(
          _FakeUseCase(calls, answer),
        ),
      ],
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
}

class _FakeUseCase implements UpdateOrderCheckCashierUseCase {
  _FakeUseCase(this.calls, this.answer);
  final List<_Call> calls;
  final Either<Failure, SuccessMessageModel> Function(_Call) answer;

  @override
  Future<Either<Failure, SuccessMessageModel>> call(
    int orderId,
    String cashierCode,
    int status,
  ) async {
    final call = _Call(orderId, cashierCode, status);
    calls.add(call);
    return answer(call);
  }
}

Future<void> _pressSave(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(CustomElevatedButton).first);
  await tester.pump();
  await tester.tap(find.byType(CustomElevatedButton).first);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 750));
}

/// Fails when [message] is cut by a line limit, or hidden by the fixed box.
void _expectFullyVisible(WidgetTester tester, String message) {
  final finder = find.text(message);
  expect(finder, findsOneWidget, reason: 'the whole message must be on screen');
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(of: finder, matching: find.byType(RichText)),
  );
  expect(paragraph.didExceedMaxLines, isFalse, reason: 'cut by a line limit');
  final rect = tester.getRect(finder);
  final screen = tester.getRect(find.byType(Scaffold));
  expect(rect.left >= screen.left && rect.right <= screen.right, isTrue);
  expect(rect.top >= screen.top && rect.bottom <= screen.bottom, isTrue);
  expect(
    find.descendant(of: find.byType(TextFormField), matching: finder),
    findsNothing,
    reason: 'squeezed into the code box',
  );
}

/// Fails when the message sits below the visible part of the scrolling page.
void _expectInsidePage(WidgetTester tester, String message) {
  final rect = tester.getRect(find.text(message));
  final page = tester.getRect(find.byType(SingleChildScrollView).first);
  expect(
    rect.top >= page.top && rect.bottom <= page.bottom,
    isTrue,
    reason: 'message at $rect, visible page at $page',
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  forEachScreenCase('a short code shows the whole validation message', (
    tester,
  ) async {
    final calls = <_Call>[];
    await _pump(
      tester,
      calls: calls,
      answer: (_) => const Right(SuccessMessageModel(message: 'success')),
    );

    await _pressSave(tester);

    final code = activeCase!.code;
    const labels = {'ar': 'كود الكاشير', 'en': 'Cashier Code'};
    expect(find.text('${labels[code]}: '), findsOneWidget);
    _expectFullyVisible(tester, _value(code, 'cashier_code_required'));
    _expectInsidePage(tester, _value(code, 'cashier_code_required'));
    expect(calls, isEmpty, reason: 'no request for an invalid code');
    await screenShot(tester, 'cashier_code_validation');
  });

  forEachScreenCase('a server error shows in full in the snack bar', (
    tester,
  ) async {
    final calls = <_Call>[];
    final code = activeCase!.code;
    final message = _value(code, 'error_cashier_code_after_session');
    await _pump(
      tester,
      calls: calls,
      answer: (_) => Left(ServerFailure(message: message)),
    );

    await tester.enterText(find.byType(TextFormField), '1234');
    await _pressSave(tester);

    _expectFullyVisible(tester, message);
    await screenShot(tester, 'cashier_code_server_error');
  });

  forEachScreenCase('the message is visible at the end of a long booking', (
    tester,
  ) async {
    await _pump(
      tester,
      calls: [],
      services: 12,
      answer: (_) => const Right(SuccessMessageModel(message: 'success')),
    );

    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    expect(position.maxScrollExtent, greaterThan(0), reason: 'page must scroll');
    position.jumpTo(position.maxScrollExtent);
    await tester.pump();

    await tester.tap(find.byType(CustomElevatedButton).first);
    await tester.pump();
    // The scroll is animated: it starts on one frame and ends on a later one.
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 750));

    final message = _value(activeCase!.code, 'cashier_code_required');
    _expectFullyVisible(tester, message);
    _expectInsidePage(tester, message);
  });

  testWidgets('the request keeps the order, the code and status 5', (
    tester,
  ) async {
    final calls = <_Call>[];
    await _pump(
      tester,
      calls: calls,
      answer: (_) => const Left(ServerFailure(message: 'stop before navigation')),
    );

    await tester.enterText(find.byType(TextFormField), ' ٤٣٢١ ');
    await _pressSave(tester);

    expect(calls, hasLength(1));
    expect(calls.single.orderId, 1266);
    expect(calls.single.code, '4321');
    expect(calls.single.status, 5);
  });

  testWidgets('a valid code removes the earlier validation message', (
    tester,
  ) async {
    await _pump(
      tester,
      calls: [],
      answer: (_) => const Left(ServerFailure(message: 'stop before navigation')),
    );

    await _pressSave(tester);
    final message = _value('ar', 'cashier_code_required');
    expect(find.text(message), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '1234');
    await _pressSave(tester);
    expect(find.text(message), findsNothing);
  });

  test('Arabic uses one term for the cashier code', () {
    final old = RegExp('رمز (ال)?كاشير');
    for (final entry in _translations('ar').entries) {
      expect(entry.value, isNot(contains(old)), reason: entry.key);
    }
  });

  test('each message keeps the full text and meaning', () {
    expect(
      _value('ar', 'cashier_code_required'),
      'يرجى إدخال كود الكاشير الصحيح',
    );
    expect(
      _value('en', 'cashier_code_required'),
      'Please enter a valid cashier code',
    );
    expect(
      _value('ar', 'error_cashier_code_after_session'),
      'يرجى إدخال كود الكاشير بعد انتهاء الجلسة',
    );
    expect(
      _value('en', 'error_cashier_code_after_session'),
      'Please enter the cashier code after the session.',
    );
  });
}
