import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/core/navigation/controller/navigation_controller.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/models/localization_model.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:spatime_cashier/features/auth/domain/usecases/login_usecase.dart';
import 'package:spatime_cashier/features/auth/presentation/providers/auth_providers.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/login_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_accept_response_model/quick_accept_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_reject_response_model/quick_reject_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_details/presentation/screens/quick_request_details_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_pricing/presentation/screens/quick_request_pricing_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_result/presentation/models/quick_request_result.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_result/presentation/screens/quick_request_result_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_request_card.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_requests_body.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
import 'support/screen_matrix.dart';

const _requestId = 151;
const _cashierId = 329;
const _specialistId = 335;
const _slot = '2026-11-02 13:30';

QuickRequestTimeModel _time(String datetime) => QuickRequestTimeModel(
  date: datetime.split(' ').first,
  time: datetime.split(' ').last,
  datetime: datetime,
);

QuickRequestOfferModel _offer({String status = 'sent'}) => QuickRequestOfferModel(
  id: 79,
  price: 250,
  status: status,
  specialist: const SpecialistModel(
    id: _specialistId,
    name: LocalizationModel(en: 'Khaled', ar: 'خالد'),
  ),
  startsAt: _time(_slot),
  endsAt: _time('2026-11-02 14:00'),
);

class _Server {
  String status = 'collecting_offers';
  bool? canPrice = true;
  QuickRequestOfferModel? myOffer;
  QuickRequestOfferModel? selectedOffer;
  QuickRequestPricingModel? pricing;
  int? orderId;
  bool inQueue = true;

  QuickRequestModel get request => QuickRequestModel(
    id: _requestId,
    status: status,
    serviceAt: 'h',
    duration: 30,
    category: const QuickRequestCategoryModel(
      id: 1,
      name: LocalizationModel(en: 'Massage', ar: 'مساج'),
    ),
    windowStart: _time('2026-11-02 12:00'),
    windowEnd: _time('2026-11-02 15:00'),
    expiresAt: _time('2026-11-01 15:10'),
    secondsLeft: 600,
    neighborhood: 'العليا',
    distanceKm: 3.2,
    canPrice: canPrice,
    myOffer: myOffer,
    selectedOffer: selectedOffer,
    pricing: pricing,
    orderId: orderId,
    customer: const QuickCustomerModel(name: 'Fatima'),
  );

  void paid() {
    status = 'awaiting_confirmation';
    canPrice = false;
    myOffer = _offer(status: 'chosen');
    selectedOffer = _offer(status: 'chosen');
    pricing = const QuickRequestPricingModel(
      price: 250, vatRate: 15, vatValue: 32.61, total: 250, currency: 'SAR');
  }
}

class _Repo implements QuickRequestsRepository {
  final server = _Server();
  Completer<void>? queueGate;
  Either<Failure, QuickRequestsResponseModel>? queueResult;
  Completer<void>? specialistsGate;
  Either<Failure, QuickSpecialistsResponseModel>? specialistsResult;
  Either<Failure, QuickSendOfferResponseModel>? sendResult;
  Either<Failure, QuickAcceptResponseModel>? acceptResult;

  final queueCashierIds = <int>[];
  final sent = <({int requestId, int cashierId, num price, int employeeId, String startsAt})>[];
  final accepted = <int>[];
  final rejected = <int>[];
  final rejectReasons = <String?>[];
  final withdrawn = <int>[];
  final ignored = <int>[];
  Either<Failure, String>? withdrawResult;
  Either<Failure, String>? ignoreResult;

  static const latency = Duration(milliseconds: 300);

  static const specialists = QuickSpecialistsResponseModel(
    data: QuickSpecialistsDataModel(specialists: [
      QuickSpecialistModel(
        id: _specialistId,
        name: LocalizationModel(en: 'Khaled', ar: 'خالد'),
        availability: 'now',
        availableFrom: _slot,
        slots: [_slot, '2026-11-02 14:00'],
      ),
      QuickSpecialistModel(
        id: 336,
        name: LocalizationModel(en: 'Busy specialist', ar: 'مشغولة'),
        slots: [],
      ),
    ]),
  );

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(
      int cashierId) async {
    queueCashierIds.add(cashierId);
    if (queueGate != null) await queueGate!.future;
    return queueResult ??
        Right(QuickRequestsResponseModel(
          data: QuickRequestsDataModel(
            requests: server.inQueue ? [server.request] : [],
          ),
        ));
  }

  @override
  Future<Either<Failure, QuickRequestDetailsResponseModel>> getQuickRequestDetails(
          int requestId, int cashierId) async =>
      Right(QuickRequestDetailsResponseModel(data: server.request));

  @override
  Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
      int requestId, int cashierId) async {
    if (specialistsGate != null) await specialistsGate!.future;
    return specialistsResult ?? const Right(specialists);
  }

  @override
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) async {
    await Future<void>.delayed(latency);
    sent.add((
      requestId: requestId,
      cashierId: cashierId,
      price: price,
      employeeId: employeeId,
      startsAt: startsAt,
    ));
    if (sendResult != null) return sendResult!;
    server.myOffer = _offer();
    server.canPrice = false;
    return const Right(QuickSendOfferResponseModel(message: 'تم إرسال العرض'));
  }

  @override
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(
      int requestId, int cashierId) async {
    await Future<void>.delayed(latency);
    accepted.add(requestId);
    if (acceptResult != null) return acceptResult!;
    server
      ..status = 'confirmed'
      ..selectedOffer = _offer(status: 'confirmed')
      ..inQueue = false;
    return Right(QuickAcceptResponseModel(
      message: 'تم تأكيد الحجز',
      data: QuickAcceptDataModel(request: server.request, orderId: 1266),
    ));
  }

  @override
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(
      int requestId, int cashierId, {String? reason}) async {
    rejected.add(requestId);
    rejectReasons.add(reason);
    server
      ..status = 'rejected'
      ..inQueue = false;
    return Right(QuickRejectResponseModel(
      message: 'تم الرفض',
      data: QuickRejectDataModel(request: server.request),
    ));
  }

  @override
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) async {
    await Future<void>.delayed(latency);
    withdrawn.add(requestId);
    if (withdrawResult != null) return withdrawResult!;
    server
      ..myOffer = null
      ..canPrice = true;
    return const Right('Offer withdrawn');
  }

  @override
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) async {
    await Future<void>.delayed(latency);
    ignored.add(requestId);
    if (ignoreResult != null) return ignoreResult!;
    server.inQueue = false;
    return const Right('Request ignored');
  }
}

class _FakeHive extends Fake implements HiveService {
  final values = <String, String>{'cashierId': '$_cashierId', 'centerId': '99'};
  @override
  String? readCashierId() => values['cashierId'];
  @override
  int? readCashierIdAsInt() => int.tryParse(values['cashierId'] ?? '');
  @override
  Future<void> writeCashierId(String value) async => values['cashierId'] = value;
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  String? readCenterId() => values['centerId'];
  @override
  int? readCenterIdAsInt() => int.tryParse(values['centerId'] ?? '');
  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

class _FakeSecureStorage extends Fake implements SecureStorageService {
  String? token = 'old-jwt';
  @override
  Future<void> writeToken(String value) async => token = value;
  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> deleteToken() async => token = null;
  @override
  Future<void> clearAll() async => token = null;
}

class _MockRemote extends Mock implements AuthRemoteDataSource {}

late _Repo _repo;

Future<void> _pump(WidgetTester tester, Widget home, {List<Override> extra = const []}) async {
  applyScreenCase(tester, const Size(375, 812));

  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => Scaffold(body: home)),
      GoRoute(
        path: AppRoutes.quickRequestDetails,
        builder: (_, s) => QuickRequestDetailsScreen(request: s.extra as QuickRequestModel),
      ),
      GoRoute(
        path: AppRoutes.quickRequestPricing,
        builder: (_, s) => QuickRequestPricingScreen(request: s.extra as QuickRequestModel),
      ),
      GoRoute(
        path: AppRoutes.quickRequestResult,
        builder: (_, s) => QuickRequestResultScreen(result: s.extra as QuickRequestResult),
      ),
    ],
  );

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      startLocale: caseLocale(const Locale('en')),
      saveLocale: false,
      child: ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(_FakeHive()),
          getQuickRequestsUseCaseProvider.overrideWithValue(GetQuickRequestsUseCase(_repo)),
          getQuickRequestDetailsUseCaseProvider
              .overrideWithValue(GetQuickRequestDetailsUseCase(_repo)),
          getQuickRequestSpecialistsUseCaseProvider
              .overrideWithValue(GetQuickRequestSpecialistsUseCase(_repo)),
          sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(_repo)),
          acceptQuickRequestUseCaseProvider.overrideWithValue(AcceptQuickRequestUseCase(_repo)),
          rejectQuickRequestUseCaseProvider.overrideWithValue(RejectQuickRequestUseCase(_repo)),
          withdrawQuickOfferUseCaseProvider.overrideWithValue(WithdrawQuickOfferUseCase(_repo)),
          ignoreQuickRequestUseCaseProvider.overrideWithValue(IgnoreQuickRequestUseCase(_repo)),
          navigationControllerProvider.overrideWith(_OnBookingsTab.new),
          ...extra,
        ],
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (context, _) => MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            builder: caseTextScale,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Future<void> _settle(WidgetTester tester, [int frames = 6]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

Finder _button(String title) => find.text(title);

Future<void> _openDetails(WidgetTester tester) async {
  await _pump(tester, const QuickRequestsBody());
  await _settle(tester);
  await tester.tap(find.byType(QuickRequestCard));
  await _settle(tester);
  expect(find.byType(QuickRequestDetailsScreen), findsOneWidget);
}

Future<void> _openPricing(WidgetTester tester) async {
  await _openDetails(tester);
  await tester.tap(_button(LocaleKeys.quick_price_request.tr()));
  await _settle(tester);
  expect(find.byType(QuickRequestPricingScreen), findsOneWidget);
}


/// The queue is on screen: the Bookings bottom tab is the active one.
class _OnBookingsTab extends NavigationController {
  @override
  NavigationState build() =>
      const NavigationState(activeTab: NavigationTab.bookings);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() => _repo = _Repo());

  group('C1 incoming requests', () {
    testWidgets('loading shows a spinner, then request 151', (tester) async {
      _repo.queueGate = Completer<void>();
      await _pump(tester, const QuickRequestsBody());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(QuickRequestCard), findsNothing);

      _repo.queueGate!.complete();
      await _settle(tester);
      expect(find.byType(QuickRequestCard), findsOneWidget);
      expect(_repo.queueCashierIds.first, _cashierId);
      expect(find.text(LocaleKeys.quick_awaiting_price.tr()), findsOneWidget);
      await _end(tester);
    });

    testWidgets('an error shows the message and retry reloads', (tester) async {
      _repo.queueResult = const Left(ServerFailure(message: 'Queue unavailable'));
      await _pump(tester, const QuickRequestsBody());
      await _settle(tester);
      expect(find.byType(CustomErrorView), findsOneWidget);
      expect(find.text('Queue unavailable'), findsOneWidget);

      _repo.queueResult = null;
      final calls = _repo.queueCashierIds.length;
      await tester.tap(find.descendant(
        of: find.byType(CustomErrorView),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ));
      await _settle(tester);
      expect(_repo.queueCashierIds.length, greaterThan(calls));
      expect(find.byType(QuickRequestCard), findsOneWidget);
      await _end(tester);
    });

    testWidgets('an empty queue shows the empty state', (tester) async {
      _repo.server.inQueue = false;
      await _pump(tester, const QuickRequestsBody());
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_no_requests.tr()), findsOneWidget);
      expect(find.byType(QuickRequestCard), findsNothing);
      await _end(tester);
    });

    testWidgets('the queue polls every 10 s and picks up a paid request',
        (tester) async {
      await _pump(tester, const QuickRequestsBody());
      await _settle(tester);
      expect(find.text(LocaleKeys.accept.tr()), findsNothing);

      _repo.server.paid();
      await tester.pump(QuickRequestsController.visibleInterval);
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_awaiting_confirmation.tr()), findsOneWidget);
      expect(find.text(LocaleKeys.accept.tr()), findsOneWidget);
      await _end(tester);
    });
  });

  group('C2 details and actions', () {
    testWidgets('collecting_offers: Price is offered, no Accept', (tester) async {
      await _openDetails(tester);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsOneWidget);
      expect(find.text(LocaleKeys.accept.tr()), findsNothing);
      await _end(tester);
    });

    testWidgets('awaiting_confirmation: Accept and Reject, no Price',
        (tester) async {
      _repo.server.paid();
      await _openDetails(tester);
      expect(find.text(LocaleKeys.accept.tr()), findsOneWidget);
      expect(find.text(LocaleKeys.reject.tr()), findsOneWidget);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsNothing);
      await _end(tester);
    });

    testWidgets('a request that leaves the queue shows as closed', (tester) async {
      await _openDetails(tester);
      _repo.server.inQueue = false;
      await tester.pump(QuickRequestsController.visibleInterval);
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_request_closed.tr()), findsOneWidget);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsNothing);
      await _end(tester);
    });

    testWidgets('a paid request that leaves the queue can still be accepted',
        (tester) async {
      await _openDetails(tester);
      expect(find.text(LocaleKeys.accept.tr()), findsNothing);
      _repo.server
        ..paid()
        ..inQueue = false;
      await tester.pump(QuickRequestsController.visibleInterval);
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_request_closed.tr()), findsNothing);
      expect(find.text(LocaleKeys.accept.tr()), findsOneWidget);

      await tester.tap(find.text(LocaleKeys.accept.tr()));
      await tester.pump(_Repo.latency);
      await _settle(tester);
      expect(_repo.accepted, [_requestId]);
      await _end(tester);
    });
  });

  group('C3 specialist, slot and offer', () {
    testWidgets('specialists loading, error and empty states', (tester) async {
      _repo.specialistsGate = Completer<void>();
      await _openPricing(tester);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      _repo.specialistsResult = const Left(ServerFailure(message: 'No staff data'));
      _repo.specialistsGate!.complete();
      await _settle(tester);
      expect(find.text('No staff data'), findsOneWidget);
      await _end(tester);

      _repo = _Repo()
        ..specialistsResult = const Right(QuickSpecialistsResponseModel(
          data: QuickSpecialistsDataModel(specialists: []),
        ));
      await _openPricing(tester);
      expect(find.text(LocaleKeys.quick_no_specialists.tr()), findsOneWidget);
      await _end(tester);
    });

    testWidgets('price + specialist 335 + slot sends one offer, then back to '
        'the list', (tester) async {
      await _openPricing(tester);
      expect(find.text(LocaleKeys.quick_write_price_first.tr()), findsOneWidget);

      await tester.enterText(find.byType(TextField), '250');
      await tester.pump();
      expect(find.text(LocaleKeys.quick_choose_specialist.tr()), findsOneWidget);

      await tester.tap(find.text('Busy specialist'));
      await tester.pump();
      expect(find.text(LocaleKeys.quick_choose_specialist.tr()), findsOneWidget);

      await tester.tap(find.text('Khaled'));
      await _settle(tester);
      final ctx = tester.element(find.byType(QuickRequestPricingScreen));
      await tester.tap(find.text(QuickRequestFormatter.time(ctx, _slot)));
      await tester.pump();
      expect(find.text(LocaleKeys.quick_send_offer.tr()), findsOneWidget);

      await tester.tap(find.text(LocaleKeys.quick_send_offer.tr()));
      await tester.tap(find.text(LocaleKeys.quick_send_offer.tr()), warnIfMissed: false);
      await _settle(tester);

      expect(_repo.sent, hasLength(1), reason: 'one offer per send');
      final s = _repo.sent.single;
      expect(s.requestId, _requestId);
      expect(s.cashierId, _cashierId);
      expect(s.price, 250);
      expect(s.employeeId, _specialistId);
      expect(s.startsAt, _slot);

      expect(find.text(LocaleKeys.success.tr()), findsOneWidget);
      await tester.tap(find.text(LocaleKeys.ok.tr()));
      await _settle(tester);
      expect(find.byType(QuickRequestPricingScreen), findsNothing);
      expect(find.byType(QuickRequestDetailsScreen), findsNothing);
      expect(find.byType(QuickRequestsBody), findsOneWidget);
      expect(find.text(LocaleKeys.quick_offer_sent.tr()), findsOneWidget);
      await _end(tester);
    });

    testWidgets('a refused offer shows the server message and stays',
        (tester) async {
      _repo.sendResult = const Left(ServerFailure(message: 'Offer not allowed'));
      await _openPricing(tester);
      await tester.enterText(find.byType(TextField), '250');
      await tester.tap(find.text('Khaled'));
      await _settle(tester);
      final ctx = tester.element(find.byType(QuickRequestPricingScreen));
      await tester.tap(find.text(QuickRequestFormatter.time(ctx, _slot)));
      await tester.pump();
      await tester.tap(find.text(LocaleKeys.quick_send_offer.tr()));
      await _settle(tester);

      expect(find.text(LocaleKeys.error.tr()), findsOneWidget);
      expect(find.text('Offer not allowed'), findsOneWidget);
      await tester.tap(find.text(LocaleKeys.ok.tr()));
      await _settle(tester);
      expect(find.byType(QuickRequestPricingScreen), findsOneWidget);
      await _end(tester);
    });
  });

  group('C4 accept and reject', () {
    testWidgets('accept from the card shows order #1266 from data.order_id',
        (tester) async {
      _repo.server.paid();
      await _pump(tester, const QuickRequestsBody());
      await _settle(tester);

      await tester.tap(find.text(LocaleKeys.accept.tr()));
      await tester.tap(find.text(LocaleKeys.accept.tr()), warnIfMissed: false);
      await _settle(tester);

      expect(_repo.accepted, [_requestId], reason: 'accepted once');
      expect(find.byType(QuickRequestResultScreen), findsOneWidget);
      expect(find.text(LocaleKeys.booking_number.tr()), findsOneWidget);
      expect(find.text('1266'), findsOneWidget);
      await _end(tester);
    });

    testWidgets('accept from details shows order #1266', (tester) async {
      _repo.server.paid();
      await _openDetails(tester);
      await tester.tap(find.text(LocaleKeys.accept.tr()));
      await _settle(tester);
      expect(find.byType(QuickRequestResultScreen), findsOneWidget);
      expect(find.text('1266'), findsOneWidget);
      await _end(tester);
    });

    testWidgets('a refused accept shows the error and no result', (tester) async {
      _repo.server.paid();
      _repo.acceptResult = const Left(ServerFailure(message: 'Already handled'));
      await _openDetails(tester);
      await tester.tap(find.text(LocaleKeys.accept.tr()));
      await _settle(tester);
      expect(find.byType(QuickRequestResultScreen), findsNothing);
      expect(find.text('Already handled'), findsOneWidget);
      await _end(tester);
    });

    testWidgets('reject asks first; declining sends nothing, confirming rejects',
        (tester) async {
      _repo.server.paid();
      await _openDetails(tester);

      await tester.tap(find.text(LocaleKeys.reject.tr()));
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_reject_confirm.tr()), findsOneWidget);
      await tester.tap(find.text(LocaleKeys.cancel.tr()).last);
      await _settle(tester);
      expect(_repo.rejected, isEmpty);

      await tester.tap(find.text(LocaleKeys.reject.tr()));
      await _settle(tester);
      await tester.tap(find.descendant(
        of: find.byType(InkWell),
        matching: find.text(LocaleKeys.confirm.tr()),
      ));
      await _settle(tester);
      expect(_repo.rejected, [_requestId]);
      expect(_repo.rejectReasons, [''], reason: 'no reason typed');
      expect(find.byType(QuickRequestResultScreen), findsOneWidget);
      expect(find.text('#$_requestId'), findsOneWidget);
      await _end(tester);
    });

    testWidgets('reject sends the typed reason (Route 13 body)', (tester) async {
      _repo.server.paid();
      await _openDetails(tester);
      await tester.tap(find.text(LocaleKeys.reject.tr()));
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_reject_reason_hint.tr()), findsOneWidget);
      await tester.enterText(
          find.byKey(const Key('app_dialog_reason_field')), '  Specialist unavailable ');
      await tester.tap(find.descendant(
        of: find.byType(InkWell),
        matching: find.text(LocaleKeys.confirm.tr()),
      ));
      await _settle(tester);
      expect(_repo.rejectReasons, ['Specialist unavailable']);
      await _end(tester);
    });
  });

  group('C6 withdraw offer and ignore (Routes 10 and 11)', () {
    Finder confirmButton() => find.descendant(
          of: find.byType(InkWell),
          matching: find.text(LocaleKeys.confirm.tr()),
        );

    testWidgets('open request without an offer: Ignore and Price, no Withdraw',
        (tester) async {
      await _openDetails(tester);
      expect(find.text(LocaleKeys.quick_ignore_request.tr()), findsOneWidget);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsOneWidget);
      expect(find.text(LocaleKeys.quick_withdraw_offer.tr()), findsNothing);
      await _end(tester);
    });

    testWidgets('ignore asks first, sends once, then back to the queue',
        (tester) async {
      await _openDetails(tester);
      await tester.tap(find.text(LocaleKeys.quick_ignore_request.tr()));
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_ignore_confirm.tr()), findsOneWidget);
      await tester.tap(find.text(LocaleKeys.cancel.tr()).last);
      await _settle(tester);
      expect(_repo.ignored, isEmpty, reason: 'declined: nothing sent');

      await tester.tap(find.text(LocaleKeys.quick_ignore_request.tr()));
      await _settle(tester);
      await tester.tap(confirmButton());
      await tester.pump(_Repo.latency);
      await _settle(tester);
      expect(_repo.ignored, [_requestId]);
      expect(find.text('Request ignored'), findsOneWidget, reason: 'server message');
      await tester.tap(find.text(LocaleKeys.ok.tr()));
      await _settle(tester);
      expect(find.byType(QuickRequestDetailsScreen), findsNothing);
      await tester.pump(QuickRequestsController.visibleInterval);
      await _settle(tester);
      expect(find.byType(QuickRequestCard), findsNothing, reason: 'hidden from queue');
      await _end(tester);
    });

    testWidgets('offer sent: Withdraw only; withdrawing offers Price again',
        (tester) async {
      _repo.server
        ..myOffer = _offer()
        ..canPrice = false;
      await _openDetails(tester);
      expect(find.text(LocaleKeys.quick_withdraw_offer.tr()), findsOneWidget);
      expect(find.text(LocaleKeys.quick_ignore_request.tr()), findsNothing);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsNothing);

      await tester.tap(find.text(LocaleKeys.quick_withdraw_offer.tr()));
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_withdraw_confirm.tr()), findsOneWidget);
      await tester.tap(confirmButton());
      await tester.pump(_Repo.latency);
      await _settle(tester);
      expect(_repo.withdrawn, [_requestId]);
      await tester.tap(find.text(LocaleKeys.ok.tr()));
      await tester.pump(QuickRequestsController.visibleInterval);
      await _settle(tester);
      expect(_button(LocaleKeys.quick_price_request.tr()), findsOneWidget,
          reason: 'server state after withdraw: can price again');
      expect(find.text(LocaleKeys.quick_withdraw_offer.tr()), findsNothing);
      await _end(tester);
    });

    testWidgets('a refused withdraw shows the server message and keeps the offer',
        (tester) async {
      _repo.server
        ..myOffer = _offer()
        ..canPrice = false;
      _repo.withdrawResult =
          const Left(ServerFailure(message: 'No offer to withdraw'));
      await _openDetails(tester);
      await tester.tap(find.text(LocaleKeys.quick_withdraw_offer.tr()));
      await _settle(tester);
      await tester.tap(confirmButton());
      await tester.pump(_Repo.latency);
      await _settle(tester);
      expect(find.text('No offer to withdraw'), findsOneWidget);
      await tester.tap(find.text(LocaleKeys.ok.tr()));
      await _settle(tester);
      expect(find.text(LocaleKeys.quick_withdraw_offer.tr()), findsOneWidget);
      await _end(tester);
    });

    testWidgets('paid request: no Withdraw and no Ignore', (tester) async {
      _repo.server.paid();
      await _openDetails(tester);
      expect(find.text(LocaleKeys.quick_withdraw_offer.tr()), findsNothing);
      expect(find.text(LocaleKeys.quick_ignore_request.tr()), findsNothing);
      await _end(tester);
    });
  });

  group('C5 login failures', () {
    late _MockRemote remote;
    late _FakeHive hive;
    late _FakeSecureStorage storage;

    Future<void> pumpLogin(WidgetTester tester) async {
      remote = _MockRemote();
      hive = _FakeHive();
      storage = _FakeSecureStorage();
      final repo = AuthRepositoryImpl(
        remote, storage, hive, AuthSessionNotifier(storage, hive));
      await _pump(
        tester,
        const LoginScreen(),
        extra: [loginUseCaseProvider.overrideWithValue(LoginUseCase(repo))],
      );
      await tester.pumpAndSettle();
    }

    Future<void> submit(WidgetTester tester) async {
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'cashier-for-test');
      await tester.enterText(fields.at(1), 'secret');
      await tester.tap(find.text(LocaleKeys.login.tr()).last);
      await tester.pumpAndSettle();
    }

    testWidgets('a response without a token shows the login error and '
        'writes no session', (tester) async {
      await pumpLogin(tester);
      when(() => remote.login(
            username: any(named: 'username'), password: any(named: 'password'),
          )).thenAnswer((_) async => const LoginResponseModel(
            token: null, center: [CenterData(id: 7)], cashier: [CashierData(id: 3)]));
      await submit(tester);

      expect(find.text(LocaleKeys.error_sign_in_failed.tr()), findsOneWidget);
      // The session from before the attempt is untouched.
      expect(storage.token, 'old-jwt');
      expect(hive.readCashierId(), isNot('3'));
      expect(hive.readCenterId(), isNot('7'));
      await _end(tester);
    });

    testWidgets('rejected credentials show the server message', (tester) async {
      await pumpLogin(tester);
      when(() => remote.login(
            username: any(named: 'username'), password: any(named: 'password'),
          )).thenThrow(BadRequestException(message: 'Invalid username or password'));
      await submit(tester);

      expect(find.text('Invalid username or password'), findsOneWidget);
      expect(storage.token, 'old-jwt');
      await _end(tester);
    });
  });

  group('every language, width and text size', () {
    Future<void> tapVisible(WidgetTester tester, Finder target) async {
      await tester.ensureVisible(target);
      await tester.pump();
      await tester.tap(target);
      await _settle(tester);
    }

    forEachScreenCase('the login screen shows without overflow', (tester) async {
      final hive = _FakeHive();
      final storage = _FakeSecureStorage();
      final repo = AuthRepositoryImpl(
        _MockRemote(),
        storage,
        hive,
        AuthSessionNotifier(storage, hive),
      );
      await _pump(
        tester,
        const LoginScreen(),
        extra: [loginUseCaseProvider.overrideWithValue(LoginUseCase(repo))],
      );
      await tester.pumpAndSettle();
      await screenShot(tester, 'login');
    });

    forEachScreenCase('a Quick Request shows without overflow', (tester) async {
      await _pump(tester, const QuickRequestsBody());
      await _settle(tester);
      await screenShot(tester, 'quick_1_queue');
      await tapVisible(tester, find.byType(QuickRequestCard));
      expect(find.byType(QuickRequestDetailsScreen), findsOneWidget);
      await screenShot(tester, 'quick_2_details');
      await tapVisible(tester, _button(LocaleKeys.quick_price_request.tr()));
      expect(find.byType(QuickRequestPricingScreen), findsOneWidget);
      await screenShot(tester, 'quick_3_pricing');
      await _end(tester);
    });
  });
}
