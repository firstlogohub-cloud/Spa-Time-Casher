import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/models/localization_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_details/presentation/widgets/quick_request_details_body.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_request_card.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

class _FakeHive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => 329;
  @override
  String? readCashierId() => '329';
}

class _Repo extends Mock implements QuickRequestsRepository {}

QuickRequestModel _request({
  int? secondsLeft,
  int? offersCount,
  int? duration = 60,
  String? neighborhood,
  QuickRequestOfferModel? myOffer,
  QuickRequestPricingModel? pricing,
}) => QuickRequestModel(
  id: 151,
  status: 'collecting_offers',
  duration: duration,
  category: const QuickRequestCategoryModel(
    id: 1,
    name: LocalizationModel(en: 'Massage', ar: 'مساج'),
  ),
  windowStart: const QuickRequestTimeModel(datetime: '2026-11-02 12:00'),
  windowEnd: const QuickRequestTimeModel(datetime: '2026-11-02 15:00'),
  secondsLeft: secondsLeft,
  offersCount: offersCount,
  neighborhood: neighborhood,
  myOffer: myOffer,
  pricing: pricing,
);

Future<void> _pump(WidgetTester tester, Widget child, _Repo repo) async {
  tester.view.physicalSize = const Size(375 * 3, 812 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      startLocale: const Locale('en'),
      saveLocale: false,
      child: ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(_FakeHive()),
          getQuickRequestDetailsUseCaseProvider
              .overrideWithValue(GetQuickRequestDetailsUseCase(repo)),
        ],
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (context, _) => MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            home: Scaffold(body: child),
          ),
        ),
      ),
    ),
  );
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

String _allText(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .map((t) => t.data ?? t.textSpan?.toPlainText() ?? '')
    .join(' | ');

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  late _Repo repo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() => repo = _Repo());

  group('formatter', () {
    test('money: no amount "-", no currency → amount alone', () {
      expect(QuickRequestFormatter.money(null, 'SAR'), '-');
      expect(QuickRequestFormatter.money(250, null), '250.00');
      expect(QuickRequestFormatter.money(32.61, 'EGP'), '32.61 EGP');
    });

    test('currency only from the server', () {
      expect(QuickRequestFormatter.currency(null), isNull);
      expect(QuickRequestFormatter.currency(''), isNull);
      expect(QuickRequestFormatter.currency('EGP'), 'EGP');
    });
  });

  group('queue card', () {
    testWidgets('no seconds_left → no countdown, not a fabricated 01:00',
        (tester) async {
      await _pump(tester, QuickRequestCard(request: _request(), onTap: () {}), repo);
      expect(find.byIcon(Icons.access_time_rounded), findsNothing);
      expect(find.text('01:00'), findsNothing);
      await _end(tester);
    });

    testWidgets('server seconds_left is shown as sent, not capped at 60 s',
        (tester) async {
      await _pump(
        tester,
        QuickRequestCard(request: _request(secondsLeft: 600), onTap: () {}),
        repo,
      );
      expect(find.byIcon(Icons.access_time_rounded), findsOneWidget);
      expect(find.textContaining(RegExp(r'^(10:00|09:5\d)$')), findsOneWidget);
      await _end(tester);
    });

    testWidgets('a poll with a new seconds_left re-syncs the countdown',
        (tester) async {
      await _pump(
        tester,
        QuickRequestCard(request: _request(secondsLeft: 600), onTap: () {}),
        repo,
      );
      await _pump(
        tester,
        QuickRequestCard(request: _request(secondsLeft: 300), onTap: () {}),
        repo,
      );
      expect(find.textContaining(RegExp(r'^(05:00|04:5\d)$')), findsOneWidget);
      await _end(tester);
    });

    testWidgets('server seconds_left below 60 is shown as sent', (tester) async {
      await _pump(
        tester,
        QuickRequestCard(request: _request(secondsLeft: 20), onTap: () {}),
        repo,
      );
      expect(find.textContaining(RegExp(r'^00:(1\d|20)$')), findsOneWidget);
      await _end(tester);
    });

    testWidgets('no offers_count / duration / neighborhood: nothing invented',
        (tester) async {
      await _pump(
        tester,
        QuickRequestCard(request: _request(duration: null), onTap: () {}),
        repo,
      );
      final text = _allText(tester);
      expect(text, isNot(contains(pluralText('quick_offers', 0))));
      expect(text, isNot(contains('null')));
      expect(text, isNot(endsWith(' · ')));
      expect(text, isNot(contains(' ·  |')));
      await _end(tester);
    });

    testWidgets('offers_count and offer price as returned; no SAR invented',
        (tester) async {
      await _pump(
        tester,
        QuickRequestCard(
          request: _request(
            offersCount: 3,
            myOffer: const QuickRequestOfferModel(id: 79, price: 250, status: 'sent'),
          ),
          onTap: () {},
        ),
        repo,
      );
      final text = _allText(tester);
      expect(text, contains(pluralText('quick_offers', 3)));
      expect(find.text('250.00'), findsOneWidget);
      expect(text, isNot(contains('SAR')));
      await _end(tester);
    });
  });

  group('details offer banner', () {
    QuickRequestModel withOffer({double? commission, double? net, double? rate}) =>
        _request(
          myOffer: QuickRequestOfferModel(
            id: 79,
            price: 250,
            commission: commission,
            commissionRate: rate,
            net: net,
            status: 'sent',
          ),
          pricing: const QuickRequestPricingModel(currency: 'EGP'),
        );

    testWidgets('commission and net from the API are shown', (tester) async {
      final request = withOffer(commission: 25, rate: 10, net: 225);
      when(() => repo.getQuickRequestDetails(151, 329)).thenAnswer(
        (_) async => Right(QuickRequestDetailsResponseModel(data: request)),
      );
      await _pump(tester, QuickRequestDetailsBody(request: request), repo);
      final text = _allText(tester);
      expect(text, contains('250.00 EGP'));
      expect(text, contains(LocaleKeys.quick_commission.tr(args: ['10'])));
      expect(text, contains('25.00 EGP'));
      expect(text, contains(LocaleKeys.quick_net_for_center.tr()));
      expect(text, contains('225.00 EGP'));
    });

    testWidgets('no commission / net from the API: rows hidden, no SAR',
        (tester) async {
      final request = withOffer().copyWith(pricing: null);
      when(() => repo.getQuickRequestDetails(151, 329)).thenAnswer(
        (_) async => Right(QuickRequestDetailsResponseModel(data: request)),
      );
      await _pump(tester, QuickRequestDetailsBody(request: request), repo);
      final text = _allText(tester);
      expect(text, contains('250'));
      expect(text, isNot(contains(LocaleKeys.quick_net_for_center.tr())));
      expect(text, isNot(contains('SAR')));
    });

    testWidgets('a failed details read keeps the queue copy, nothing invented',
        (tester) async {
      final request = withOffer(commission: 25, rate: 10, net: 225);
      when(() => repo.getQuickRequestDetails(151, 329)).thenAnswer(
        (_) async => const Left(ServerFailure(message: 'boom')),
      );
      await _pump(tester, QuickRequestDetailsBody(request: request), repo);
      expect(_allText(tester), contains('225.00 EGP'));
      expect(find.byKey(const ValueKey('quick_request_details_error')),
          findsOneWidget);
      expect(_allText(tester), contains('boom'));
      when(() => repo.getQuickRequestDetails(151, 329)).thenAnswer(
        (_) async => Right(QuickRequestDetailsResponseModel(data: request)),
      );
      await tester.tap(find.byKey(const ValueKey('quick_request_details_retry')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('quick_request_details_error')),
          findsNothing);
    });
  });
}
