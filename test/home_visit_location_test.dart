// Home bookings show where the visit is (2026-11-26).
//
// get_order_details returns the visit coordinates with the keys swapped
// (spatime-backend 7eeb72d: 'lng' => orders.lat, 'lat' => orders.longt), so
// the app reads the latitude from `lng`. Before this change the Cashier app
// parsed them but never showed them.
// ignore_for_file: depend_on_referenced_packages
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/features/bookings/features/booking_details/presentation/widgets/booking_info_section.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_details/presentation/widgets/quick_customer_map.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/utills/home_visit_location.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/home_visit_location_section.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import 'support/screen_matrix.dart';

String _en(String key) => CodegenLoader.mapLocales['en']![key] as String;

/// A get_order_details row as the backend sends it for a home booking whose
/// customer chose 24.7136, 46.6753 (Riyadh): the keys arrive swapped.
Map<String, dynamic> _row({
  String type = 'h',
  Object? lat = '46.6753',
  Object? lng = '24.7136',
}) =>
    {
      'number': 1400,
      'order_type': type,
      'status': 1,
      'date': '2026-11-26',
      'client': 'عبدالرحمن محمد الشهراني',
      'mobile_no': '966500000777',
      'lng': lng,
      'lat': lat,
      'payment_method': 'c',
      'total': '575.00',
      'services': {
        'id': 1,
        'name': {'ar': 'مساج', 'en': 'Massage'},
      },
      'employees': {
        'id': 2,
        'name': {'ar': 'خالد عبدالله', 'en': 'Khaled Abdullah'},
      },
      'start_time': '2026-11-26 14:00:00',
      'end_time': '2026-11-26 15:00:00',
    };

class _Bookings extends BookingsController {
  _Bookings(this.order);
  final TodayOrder order;

  @override
  BookingsState build() => BookingsState(orderDetails: [order]);
}

Future<void> _pump(WidgetTester tester, TodayOrder order, Widget body) async {
  applyScreenCase(tester, const Size(375, 812));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        bookingsControllerProvider.overrideWith(() => _Bookings(order)),
      ],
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

  group('HomeVisitLocation', () {
    test('reads the latitude from `lng` and the longitude from `lat`', () {
      final visit = HomeVisitLocation.fromOrder(TodayOrder.fromJson(_row()))!;
      expect(visit.latitude, 24.7136);
      expect(visit.longitude, 46.6753);
    });

    test('numbers are read as well as text', () {
      final order = TodayOrder.fromJson(_row(lat: 46.6753, lng: 24.7136));
      expect(order.lat, '46.6753');
      final visit = HomeVisitLocation.fromOrder(order)!;
      expect(visit.latitude, 24.7136);
      expect(visit.longitude, 46.6753);
    });

    test('a center booking has no visit location', () {
      final order = TodayOrder.fromJson(_row(type: 'c'));
      expect(HomeVisitLocation.isHomeBooking(order), isFalse);
      expect(HomeVisitLocation.fromOrder(order), isNull);
    });

    test('a home booking without usable coordinates has none', () {
      for (final (lat, lng) in const [
        (null, null),
        ('', ''),
        ('46.6', null),
        ('0', '0'),
        ('46.6', '95'),
        ('abc', '24.7'),
      ]) {
        final order = TodayOrder.fromJson(_row(lat: lat, lng: lng));
        expect(HomeVisitLocation.isHomeBooking(order), isTrue);
        expect(HomeVisitLocation.fromOrder(order), isNull, reason: '$lat,$lng');
      }
    });
  });

  group('booking screens', () {
    testWidgets('a home booking shows the visit map on details and confirm', (
      tester,
    ) async {
      final order = TodayOrder.fromJson(_row());
      for (final body in const [BookingInfoSection(), BookingConfirmBody()]) {
        await _pump(tester, order, body);
        expect(find.text(_en(LocaleKeys.visit_location)), findsOneWidget);
        final map = tester.widget<QuickCustomerMap>(
          find.byKey(const ValueKey('home-visit-map')),
        );
        expect(map.location?.lat, 24.7136);
        expect(map.location?.lng, 46.6753);
      }
    });

    testWidgets('a home booking without a location says so', (tester) async {
      final order = TodayOrder.fromJson(_row(lat: null, lng: null));
      await _pump(tester, order, const BookingConfirmBody());
      expect(find.text(_en(LocaleKeys.visit_location)), findsOneWidget);
      expect(
        find.text(_en(LocaleKeys.visit_location_missing)),
        findsOneWidget,
      );
      expect(find.byType(QuickCustomerMap), findsNothing);
    });

    testWidgets('a center booking shows no visit location', (tester) async {
      final order = TodayOrder.fromJson(_row(type: 'c'));
      for (final body in const [BookingInfoSection(), BookingConfirmBody()]) {
        await _pump(tester, order, body);
        expect(find.text(_en(LocaleKeys.visit_location)), findsNothing);
        expect(find.byType(QuickCustomerMap), findsNothing);
      }
    });
  });

  // The section alone: BookingConfirmBody's payment/total row overflows by
  // 4.8 px at en 320x568 x1.3 after other screens rendered in the same run,
  // for center bookings too (existing, not part of this change).
  forEachScreenCase('the visit location section shows without overflow', (
    tester,
  ) async {
    for (final row in [_row(), _row(lat: null, lng: null)]) {
      final order = TodayOrder.fromJson(row);
      await _pump(
        tester,
        order,
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [HomeVisitLocationSection(order: order)]),
        ),
      );
      expect(
        find.byKey(
          ValueKey(
            row['lat'] == null
                ? 'home-visit-location-missing'
                : 'home-visit-map',
          ),
        ),
        findsOneWidget,
      );
    }
  });
}
