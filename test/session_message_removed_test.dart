// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/app/router/app_router.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/auth/session_rejection.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/di.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/data/repositories/bookings_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_order_details_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_check_cashier_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_status_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/features/bookings/features/booking_details/presentation/widgets/booking_action_button.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

const _expiredTexts = [
  'Your session has expired. Please log in again.',
  'انتهت جلستك. يرجى تسجيل الدخول مرة أخرى.',
  'Session expired',
  'انتهت',
];

class _Storage extends Fake implements SecureStorageService {
  String? token = 'jwt-cashier';

  @override
  Future<String?> readToken() async => token;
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
    return ResponseBody.fromString(jsonEncode(body), status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

TodayOrder _order(int status) => TodayOrder.fromJson({
  'number': 1266,
  'order_type': 'c',
  'status': status,
  'date': '2026-11-02',
  'client': 'عبدالرحمن محمد الشهراني',
  'mobile_no': '+966501234567',
  'payment_method': 'c',
  'total': '1250.5',
  'start_time': '14:00:00',
  'end_time': '15:30:00',
});

void main() {
  late AuthSessionNotifier session;
  late BookingsRepositoryImpl repo;
  late _Backend backend;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  void useBackend(int status, Map<String, Object?> body) {
    backend = _Backend(status, body);
    final storage = _Storage();
    session = AuthSessionNotifier(storage, _Hive());
    if (getIt.isRegistered<AuthSessionNotifier>()) {
      getIt.unregister<AuthSessionNotifier>();
    }
    getIt.registerSingleton<AuthSessionNotifier>(session);
    repo = BookingsRepositoryImpl(
      BookingsRemoteDatasourceImpl(
        DioApiClient(
          NetworkStateNotifier(),
          storage,
          session,
          httpClientAdapter: backend,
          baseUrl: 'https://cashier.invalid/mdq',
        ),
      ),
    );
  }

  tearDown(() {
    if (getIt.isRegistered<AuthSessionNotifier>()) {
      getIt.unregister<AuthSessionNotifier>();
    }
  });

  Future<ProviderContainer> pump(
    WidgetTester tester,
    Widget body,
    int orderStatus,
    String code,
  ) async {
    tester.view.physicalSize = const Size(375, 812) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        bookingsControllerProvider.overrideWith(
          () => _Controller(_order(orderStatus)),
        ),
        updateOrderCheckCashierUseCaseProvider.overrideWithValue(
          UpdateOrderCheckCashierUseCase(repo),
        ),
        updateOrderStatusUseCaseProvider.overrideWithValue(
          UpdateOrderStatusUseCase(repo),
        ),
        getOrderDetailsUseCaseProvider.overrideWithValue(
          GetOrderDetailsUseCase(repo),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'unused-codegen-loader',
          startLocale: Locale(code),
          saveLocale: false,
          assetLoader: const CodegenLoader(),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, child) => MaterialApp(
              locale: context.locale,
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
    return container;
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 750));
  }

  void expectNoSessionMessage() {
    expect(find.byType(SnackBar), findsNothing);
    for (final text in _expiredTexts) {
      expect(find.textContaining(text), findsNothing, reason: text);
    }
  }

  const rejected = {'status': false, 'code': 'token_expired', 'message': 'Token is Expired'};

  for (final code in const ['ar', 'en']) {
    testWidgets('booking confirm: an expired session shows no message ($code)', (
      tester,
    ) async {
      useBackend(401, rejected);
      await pump(tester, const BookingConfirmBody(), 3, code);

      await tester.enterText(find.byType(TextFormField), '4321');
      await tester.tap(find.byType(CustomElevatedButton).first);
      await settle(tester);

      expect(backend.sent, hasLength(1));
      expect(sessionRejected, isTrue);
      expectNoSessionMessage();
      expect(find.textContaining('Token is Expired'), findsNothing);
      expect(
        AppRouter.resolveRedirect(
          location: AppRoutes.bookingDetails,
          isAuthenticated: true,
          sessionExpired: session.sessionExpired,
        ),
        AppRoutes.login,
        reason: 'the cashier is taken to login instead',
      );
    });

    testWidgets('booking details: an expired session shows no message ($code)', (
      tester,
    ) async {
      useBackend(401, rejected);
      final container = await pump(tester, const BookingActionButton(), 1, code);

      await tester.tap(find.byType(CustomElevatedButton).first);
      await settle(tester);

      expect(backend.sent, hasLength(1));
      expect(sessionRejected, isTrue);
      expect(
        container.read(bookingsControllerProvider).updateStatus,
        NetworkState.error,
      );
      expectNoSessionMessage();
    });
  }

  testWidgets('a session rejection in the body of an HTTP 200 shows no '
      'message either', (tester) async {
    useBackend(200, rejected);
    await pump(tester, const BookingActionButton(), 1, 'ar');
    await tester.tap(find.byType(CustomElevatedButton).first);
    await settle(tester);

    expect(sessionRejected, isTrue);
    expectNoSessionMessage();
  });

  group('other errors keep their message', () {
    testWidgets('a server error on booking details', (tester) async {
      useBackend(500, {'message': 'Server Error'});
      await pump(tester, const BookingActionButton(), 1, 'en');
      await tester.tap(find.byType(CustomElevatedButton).first);
      await settle(tester);

      expect(sessionRejected, isFalse);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Server Error'), findsOneWidget);
    });

    testWidgets('a wrong cashier code on booking confirm', (tester) async {
      useBackend(500, {'message': 'failed', 'code': 839});
      await pump(tester, const BookingConfirmBody(), 3, 'en');
      await tester.enterText(find.byType(TextFormField), '9999');
      await tester.tap(find.byType(CustomElevatedButton).first);
      await settle(tester);

      expect(sessionRejected, isFalse);
      expect(find.text('The code is incorrect. Please try again.'), findsOneWidget);
    });

    testWidgets('a 401 that is not a session rejection is not hidden', (
      tester,
    ) async {
      useBackend(401, {'status': false, 'message': 'Not allowed here'});
      await pump(tester, const BookingActionButton(), 1, 'en');
      await tester.tap(find.byType(CustomElevatedButton).first);
      await settle(tester);

      expect(sessionRejected, isFalse);
      expect(find.byType(SnackBar), findsOneWidget);
    });
  });

  test('a new login clears the rejection, so errors show again', () async {
    useBackend(401, rejected);
    session.markSessionExpired();
    expect(sessionRejected, isTrue);
    await session.onLoginSuccess();
    expect(sessionRejected, isFalse);
  });
}

class _Controller extends BookingsController {
  _Controller(this.order);

  final TodayOrder order;

  @override
  BookingsState build() => BookingsState(orderDetails: [order]);
}
