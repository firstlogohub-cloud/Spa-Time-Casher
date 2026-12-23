import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/features/bookings/presentation/utills/order_utils.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/utils/ticket_display.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/controllers/previous_bookings_controller.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/widgets/previous_bookings_body.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

Future<void> _pumpLocale(WidgetTester tester, String code) async {
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'unused-codegen-loader',
      startLocale: Locale(code),
      saveLocale: false,
      assetLoader: const CodegenLoader(),
      child: Builder(
        builder: (context) => MaterialApp(
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          home: const SizedBox(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Live source lines only, so commented-out old code does not count.
String _liveSource(String path) => File(path)
    .readAsLinesSync()
    .where((line) => !line.trimLeft().startsWith('//'))
    .join('\n');

class _FailedPreviousBookings extends PreviousBookingsController {
  int loads = 0;

  @override
  PreviousBookingsState build() => const PreviousBookingsState(
    previousOrdersStatus: NetworkState.error,
    errorMessage: 'failed',
  );

  @override
  Future<void> previousBookings() async {
    loads++;
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  const orderStatuses = {
    'en': {
      1: 'Pending',
      2: 'Rejected',
      3: 'Accepted',
      4: 'Paid',
      5: 'Completed',
      6: 'Cancelled',
      7: 'Refunded',
      99: 'Unknown status',
    },
    'ar': {
      1: 'قيد الانتظار',
      2: 'مرفوض',
      3: 'مقبول',
      4: 'مدفوع',
      5: 'مكتمل',
      6: 'ملغى',
      7: 'مسترد',
      99: 'حالة غير معروفة',
    },
  };
  const ticketStatuses = {
    'en': {1: 'New', 2: 'Solved', 3: 'Closed', 9: 'Unknown status'},
    'ar': {1: 'جديدة', 2: 'تم الحل', 3: 'مغلقة', 9: 'حالة غير معروفة'},
  };
  const payments = {
    'en': {
      'c': 'Cash',
      'r': 'Credit card',
      'w': 'Wallet',
      'm': 'Mada card',
      'x': 'Not available',
    },
    'ar': {
      'c': 'نقدًا',
      'r': 'بطاقة ائتمان',
      'w': 'المحفظة',
      'm': 'بطاقة مدى',
      'x': 'غير متوفر',
    },
  };

  for (final code in const ['en', 'ar']) {
    testWidgets('every order status has its own label ($code)', (tester) async {
      await _pumpLocale(tester, code);
      for (final entry in orderStatuses[code]!.entries) {
        expect(OrderUtils.statusLabel(entry.key), entry.value);
      }
      expect(OrderUtils.statusLabel(null), orderStatuses[code]![99]);
    });

    testWidgets('ticket statuses use the ticket meanings ($code)', (
      tester,
    ) async {
      await _pumpLocale(tester, code);
      for (final entry in ticketStatuses[code]!.entries) {
        expect(ticketStatusLabel(entry.key), entry.value);
      }
    });

    testWidgets('every payment code has a label, none is blank ($code)', (
      tester,
    ) async {
      await _pumpLocale(tester, code);
      for (final entry in payments[code]!.entries) {
        expect(OrderUtils.paymentMethodLabel(entry.key), entry.value);
      }
      expect(OrderUtils.paymentMethodLabel(null), payments[code]!['x']);
    });
  }

  testWidgets('order type names the center in Arabic', (tester) async {
    await _pumpLocale(tester, 'ar');
    expect(OrderUtils.orderTypeName('c'), 'مركز');
    expect(OrderUtils.orderTypeName('h'), 'منزل');
  });

  test('a solved ticket is not shown as a failure', () {
    expect(ticketStatusColor(2), AppColors.green);
    expect(ticketStatusColor(3), AppColors.redColor);
  });

  test('order status colors keep their previous values', () {
    expect(OrderUtils.labelColor(1), AppColors.lightBlueColor);
    expect(OrderUtils.labelColor(3), AppColors.lightBlueColor);
    expect(OrderUtils.labelColor(5), AppColors.green);
    expect(OrderUtils.labelColor(6), AppColors.redColor);
  });

  group('screens', () {
    const f = 'lib/features';
    const bodies = [
      '$f/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart',
      '$f/bookings/features/booking_confirm/presentation/widgets/booking_complete_body.dart',
      '$f/bookings/features/booking_cancel/presentation/widgets/booking_cancel_body.dart',
      '$f/settings/features/previous_bookings/presentation/screens/previous_booking_details_body.dart',
    ];

    for (final path in bodies) {
      final name = path.split('/').last;

      test('$name uses the translated currency, payment and heading', () {
        final source = _liveSource(path);
        expect(source, isNot(contains(' SR"')));
        expect(source, contains('formatMoney('));
        expect(source, contains('OrderUtils.paymentMethodLabel('));
        expect(source, contains('LocaleKeys.booking.tr()'));
        expect(source, isNot(contains('LocaleKeys.bookings_tab.tr()')));
      });
    }

    test('the booking accept button says accept and still sends status 3', () {
      final source = _liveSource(
        '$f/bookings/features/booking_details/presentation/widgets/booking_action_button.dart',
      );
      expect(source, contains('title: LocaleKeys.accept.tr()'));
      expect(source, contains('_updateStatus(context, ref, 3)'));
    });

    test('a ticket row shows the ticket id as ticket number', () {
      final source = _liveSource(
        '$f/settings/features/my_ticketing/presentation/widgets/ticket_content.dart',
      );
      expect(source, contains('ticketStatusLabel(ticket?.status)'));
      expect(source, contains("ticket?.id?.toString() ?? ''"));
      expect(source, isNot(contains('OrderUtils.statusLabel')));
    });

    testWidgets('retry on previous bookings reloads previous bookings', (
      tester,
    ) async {
      final fake = _FailedPreviousBookings();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            previousBookingsControllerProvider.overrideWith(() => fake),
          ],
          child: EasyLocalization(
            supportedLocales: const [Locale('en'), Locale('ar')],
            path: 'unused-codegen-loader',
            startLocale: const Locale('en'),
            saveLocale: false,
            assetLoader: const CodegenLoader(),
            child: ScreenUtilInit(
              designSize: const Size(414, 896),
              builder: (context, _) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: const Scaffold(body: PreviousBookingsBody()),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Try Again').last);
      await tester.pump();
      expect(fake.loads, 1);
    });
  });

  test('the corrected Arabic and English texts are in place', () {
    Map<String, dynamic> load(String code) =>
        json.decode(File('assets/translations/$code.json').readAsStringSync())
            as Map<String, dynamic>;
    final en = load('en');
    final ar = load('ar');

    expect(en['shift_number'], 'Shift {num}');
    expect(en['my_ticket'], 'My Tickets');
    expect(ar['my_ticket'], 'تذاكري');
    expect(en['app_version'], 'App Version {version}');
    expect(ar['working_hours_range'], 'من {from} إلى {to}');
    expect(ar['until'], 'حتى');
    expect(ar['cancel_booking'], 'إلغاء الحجز');
    expect(ar['specialists'], 'الأخصائيون');
    expect(ar['center_now_offline'], 'المركز مغلق الآن');
    expect(ar['specialist_now_online'], 'الأخصائي متاح الآن');
    expect(ar['quick_withdraw_offer'], 'سحب العرض');
    expect(ar['how_can_we_help_you'], 'كيف يمكننا مساعدتك؟');
  });
}
