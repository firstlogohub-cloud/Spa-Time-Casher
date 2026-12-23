// Cashier booking screens in every language, screen width and text size.
// Overflow errors are not filtered: any overflow fails the test.
// ignore_for_file: depend_on_referenced_packages
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/data/models/today_order_response_model/today_bookings_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/booking_cancel/presentation/widgets/booking_cancel_body.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_complete_body.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/screens/previous_booking_details_body.dart';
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
  'services': {
    'id': 1,
    'name': {'ar': 'مساج الجسم الكامل بالزيوت', 'en': 'Full body oil massage'},
  },
  'employees': {
    'id': 2,
    'name': {'ar': 'خالد عبدالله', 'en': 'Khaled Abdullah'},
  },
  'start_time': '2026-11-02 14:00:00',
  'end_time': '2026-11-02 15:30:00',
});

class _Bookings extends BookingsController {
  @override
  BookingsState build() => BookingsState(orderDetails: [_detail]);
}

Future<void> _pump(WidgetTester tester, Widget body) async {
  applyScreenCase(tester, const Size(375, 812));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [bookingsControllerProvider.overrideWith(_Bookings.new)],
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'unused-codegen-loader',
        startLocale: caseLocale(const Locale('en')),
        saveLocale: false,
        assetLoader: const CodegenLoader(),
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (context, child) => MaterialApp(
            locale: context.locale,
            builder: caseTextScale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: Scaffold(body: body),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  forEachScreenCase('the booking list shows without overflow', (tester) async {
    await _pump(
      tester,
      ListView(
        children: const [
          OrderCard(
            order: OrderModel(
              number: 1266,
              orderType: 'c',
              status: 3,
              date: '2026-11-02',
              client: 'عبدالرحمن محمد الشهراني',
            ),
          ),
          OrderCard(
            order: OrderModel(
              number: 1267,
              orderType: 'h',
              status: 1,
              date: '2026-11-02 14:05:00',
              client: 'Abdulrahman Mohammed',
            ),
          ),
        ],
      ),
    );
    expect(find.byType(OrderCard), findsNWidgets(2));
    await screenShot(tester, 'bookings_list');
  });

  forEachScreenCase('confirming a booking shows without overflow', (
    tester,
  ) async {
    await _pump(tester, const BookingConfirmBody());
    expect(find.textContaining('1250.50'), findsOneWidget);
    expect(find.text('\u2066+966501234567\u2069'), findsOneWidget);
    await screenShot(tester, 'booking_confirm');
  });

  forEachScreenCase('a completed booking shows without overflow', (
    tester,
  ) async {
    await _pump(tester, const BookingCompleteBody());
    await screenShot(tester, 'booking_complete');
  });

  forEachScreenCase('a cancelled booking shows without overflow', (
    tester,
  ) async {
    await _pump(tester, const BookingCancelBody());
    await screenShot(tester, 'booking_cancel');
  });

  forEachScreenCase('a previous booking shows without overflow', (
    tester,
  ) async {
    await _pump(tester, const PreviousBookingDetailsBody());
    await screenShot(tester, 'booking_previous_details');
  });
}
