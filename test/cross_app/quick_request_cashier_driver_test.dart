import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/config/environment.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:spatime_cashier/features/auth/domain/usecases/login_usecase.dart';
import 'package:spatime_cashier/features/auth/presentation/providers/auth_providers.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/login_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/datasources/quick_requests_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/repositories/quick_requests_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_details/presentation/screens/quick_request_details_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_pricing/presentation/screens/quick_request_pricing_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_result/presentation/models/quick_request_result.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_result/presentation/screens/quick_request_result_screen.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_request_card.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_requests_body.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

const _mockUrl = String.fromEnvironment('QR_MOCK_URL');
const _phase = String.fromEnvironment('QR_PHASE');

const _requestId = 151;
const _offerId = 79;
const _orderId = 1266;
const _cashierId = 329;
const _specialistId = 335;
const _slot = '2026-11-02 10:30';

class _MemSecureStorage extends Fake implements SecureStorageService {
  String? token;
  @override
  Future<void> writeToken(String value) async => token = value;
  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> deleteToken() async => token = null;
  @override
  Future<void> clearAll() async => token = null;
}

class _MemHive extends Fake implements HiveService {
  final values = <String, String>{};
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

final _blockedHosts = <String>{};

class _LoopbackOnlyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.connectionFactory = (uri, proxyHost, proxyPort) {
      if (uri.host != '127.0.0.1') {
        _blockedHosts.add(uri.host);
        return Future.error(
          SocketException('blocked: ${uri.host} is not the local mock'),
        );
      }
      return Socket.startConnect(uri.host, uri.port);
    };
    return client;
  }
}

Future<Map<String, dynamic>> _http(
  WidgetTester tester,
  String method,
  String path, {
  Map<String, dynamic>? body,
  String? token,
}) async {
  final result = await tester.runAsync(() async {
    final client = HttpClient();
    try {
      final req = await client.openUrl(method, Uri.parse('$_mockUrl$path'));
      req.headers.contentType = ContentType.json;
      if (token != null) req.headers.set('Authorization', 'Bearer $token');
      if (body != null) req.write(jsonEncode(body));
      final res = await req.close();
      return jsonDecode(await utf8.decodeStream(res)) as Map<String, dynamic>;
    } finally {
      client.close(force: true);
    }
  });
  return result!;
}

Future<Map<String, dynamic>> _mockState(WidgetTester tester) async =>
    ((await _http(tester, 'GET', '/__mock/state'))['data'] as Map)
        .cast<String, dynamic>();

Map<String, dynamic> _request151(Map<String, dynamic> s) =>
    ((s['requests'] as List).cast<Map>().firstWhere(
          (r) => r['id'] == _requestId,
        )).cast<String, dynamic>();

late _MemSecureStorage _storage;
late _MemHive _hive;
late List<Override> _overrides;

void _buildRealStack() {
  _storage = _MemSecureStorage();
  _hive = _MemHive();
  final session = AuthSessionNotifier(_storage, _hive);
  final client = DioApiClient(NetworkStateNotifier(), _storage, session);
  final authRepo = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(client),
    _storage,
    _hive,
    session,
  );
  final repo = QuickRequestsRepositoryImpl(
    QuickRequestsRemoteDatasourceImpl(client),
  );
  _overrides = [
    hiveServiceProvider.overrideWithValue(_hive),
    loginUseCaseProvider.overrideWithValue(LoginUseCase(authRepo)),
    getQuickRequestsUseCaseProvider.overrideWithValue(GetQuickRequestsUseCase(repo)),
    getQuickRequestDetailsUseCaseProvider
        .overrideWithValue(GetQuickRequestDetailsUseCase(repo)),
    getQuickRequestSpecialistsUseCaseProvider
        .overrideWithValue(GetQuickRequestSpecialistsUseCase(repo)),
    sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(repo)),
    acceptQuickRequestUseCaseProvider.overrideWithValue(AcceptQuickRequestUseCase(repo)),
    rejectQuickRequestUseCaseProvider.overrideWithValue(RejectQuickRequestUseCase(repo)),
    withdrawQuickOfferUseCaseProvider.overrideWithValue(WithdrawQuickOfferUseCase(repo)),
    ignoreQuickRequestUseCaseProvider.overrideWithValue(IgnoreQuickRequestUseCase(repo)),
  ];
}

Future<void> _pump(WidgetTester tester, Widget home) async {
  tester.view.physicalSize = const Size(375 * 3, 812 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final originalOnError = FlutterError.onError;
  FlutterError.onError = (details) {
    final text = details.exceptionAsString();
    if (!text.contains('blocked:')) {
      originalOnError?.call(details);
    }
  };
  addTearDown(() => FlutterError.onError = originalOnError);

  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => Scaffold(body: home)),
      GoRoute(
        path: AppRoutes.quickRequestDetails,
        builder: (_, s) =>
            QuickRequestDetailsScreen(request: s.extra as QuickRequestModel),
      ),
      GoRoute(
        path: AppRoutes.quickRequestPricing,
        builder: (_, s) =>
            QuickRequestPricingScreen(request: s.extra as QuickRequestModel),
      ),
      GoRoute(
        path: AppRoutes.quickRequestResult,
        builder: (_, s) =>
            QuickRequestResultScreen(result: s.extra as QuickRequestResult),
      ),
    ],
  );

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      startLocale: const Locale('en'),
      saveLocale: false,
      child: ProviderScope(
        overrides: _overrides,
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (context, _) => MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _until(
  WidgetTester tester,
  bool Function() done,
  String what, {
  int tries = 80,
}) async {
  for (var i = 0; i < tries; i++) {
    if (done()) return;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 75)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
  fail('Timed out waiting for: $what');
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 20));
}

QuickRequestsState _queue(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(Navigator).first))
        .read(quickRequestsControllerProvider);

Future<void> _login(WidgetTester tester) async {
  await _pump(tester, const LoginScreen());
  await tester.pump(const Duration(milliseconds: 300));
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), 'mock_cashier');
  await tester.enterText(fields.at(1), 'mock-pass');
  await tester.tap(find.text(LocaleKeys.login.tr()).last);
  await _until(tester, () => _storage.token != null, 'cashier token stored');
  expect(_storage.token, 'mock-cashier-token-329');
  expect(_hive.readCashierIdAsInt(), _cashierId);
  expect(_hive.readCenterIdAsInt(), 99);
  await _end(tester);
}

Future<void> _openQueue(WidgetTester tester) async {
  await _pump(tester, const QuickRequestsBody());
  await _until(
    tester,
    () => _queue(tester).requests.isNotEmpty ||
        (_queue(tester).status.name == 'success'),
    'queue loaded',
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    HttpOverrides.global = _LoopbackOnlyHttpOverrides();
    final cacheDir = Directory.systemTemp.createTempSync('qr_cashier_driver');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => cacheDir.path,
        );
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(_buildRealStack);
  tearDownAll(() {
    // ignore: avoid_print
    print('non-loopback hosts blocked: ${_blockedHosts.toList()}');
  });

  final skip = _mockUrl.isEmpty
      ? 'cross-app driver: run via run_cross_app.sh (needs QR_MOCK_URL)'
      : null;

  test('safety: BASE_URL and the mock are loopback only', () {
    final base = Uri.parse(Environment.baseUrl);
    final mock = Uri.parse(_mockUrl);
    expect(base.host, '127.0.0.1', reason: 'BASE_URL ${Environment.baseUrl}');
    expect(mock.host, '127.0.0.1');
    expect(base.port, mock.port);
  }, skip: skip);

  testWidgets('phase offer: login → queue 151 → details → specialist 335 + '
      'slot → offer 79 sent once', (tester) async {
    await _login(tester);

    await _openQueue(tester);
    expect(_queue(tester).requests.map((r) => r.id), [_requestId]);
    expect(_queue(tester).requests.single.status, 'collecting_offers');
    expect(find.byType(QuickRequestCard), findsOneWidget);

    await tester.tap(find.byType(QuickRequestCard));
    await _until(
      tester,
      () => find.text(LocaleKeys.quick_price_request.tr()).evaluate().isNotEmpty,
      'details with Price button',
    );
    expect(find.text(LocaleKeys.accept.tr()), findsNothing);
    await tester.tap(find.text(LocaleKeys.quick_price_request.tr()));
    await _until(tester, () => find.text('Khaled').evaluate().isNotEmpty,
        'specialists from the mock');

    await tester.enterText(find.byType(TextField), '250');
    await tester.pump();
    await tester.tap(find.text('Khaled'));
    await tester.pump(const Duration(milliseconds: 300));
    final ctx = tester.element(find.byType(QuickRequestPricingScreen));
    await tester.tap(find.text(QuickRequestFormatter.time(ctx, _slot)));
    await tester.pump();

    await tester.tap(find.text(LocaleKeys.quick_send_offer.tr()));
    await tester.tap(find.text(LocaleKeys.quick_send_offer.tr()),
        warnIfMissed: false);
    await _until(
      tester,
      () => find.text(LocaleKeys.success.tr()).evaluate().isNotEmpty,
      'offer success dialog',
    );
    await tester.tap(find.text(LocaleKeys.ok.tr()));
    await _until(
      tester,
      () => find.byType(QuickRequestPricingScreen).evaluate().isEmpty &&
          find.byType(QuickRequestsBody).evaluate().isNotEmpty,
      'back on the queue',
    );
    expect(find.byType(QuickRequestDetailsScreen), findsNothing);
    await _until(
      tester,
      () => _queue(tester).requests.firstOrNull?.myOffer?.id == _offerId,
      'queue shows my_offer 79',
    );
    await _end(tester);

    final s = await _mockState(tester);
    final r = _request151(s);
    expect(r['status'], 'collecting_offers');
    expect(r['offers'], [
      {
        'id': _offerId,
        'status': 'pending',
        'price': 250.0,
        'employee_id': _specialistId,
        'starts_at': _slot,
      },
    ]);
    expect(s['violations'], isEmpty, reason: '${s['violations']}');
  }, skip: skip != null || _phase != 'offer');

  testWidgets('phase accept: paid 151 is in the queue as '
      'awaiting_confirmation → Accept → order #1266', (tester) async {
    await _login(tester);

    await _openQueue(tester);
    final queued = _queue(tester).requests.single;
    expect(queued.id, _requestId);
    expect(queued.status, 'awaiting_confirmation',
        reason: 'mock ASSUMPTION queue_includes_awaiting (B4)');
    expect(queued.selectedOffer?.id, _offerId);

    await tester.tap(find.byType(QuickRequestCard));
    await _until(
      tester,
      () => find.byType(QuickRequestDetailsScreen).evaluate().isNotEmpty,
      'details',
    );
    expect(find.text(LocaleKeys.quick_price_request.tr()), findsNothing);
    final accept = find.descendant(
      of: find.byType(QuickRequestDetailsScreen),
      matching: find.text(LocaleKeys.accept.tr()),
    );
    expect(accept, findsOneWidget);
    await tester.tap(accept);
    await _until(
      tester,
      () => find.byType(QuickRequestResultScreen).evaluate().isNotEmpty,
      'result screen',
    );

    final ctx = tester.element(find.byType(QuickRequestResultScreen));
    Finder onResult(String text) => find.descendant(
          of: find.byType(QuickRequestResultScreen),
          matching: find.text(text),
        );
    expect(onResult('$_orderId'), findsOneWidget,
        reason: 'order_id only at top-level data.order_id (B3)');
    expect(onResult('Khaled'), findsOneWidget);
    expect(onResult(QuickRequestFormatter.dateTime(ctx, _slot)), findsOneWidget,
        reason: 'session time is the offer start, not the requested window');
    expect(onResult('250 SAR'), findsOneWidget, reason: 'total');
    expect(onResult(LocaleKeys.quick_booking_confirmed.tr()), findsOneWidget);

    await tester.tap(find.text(LocaleKeys.quick_back_to_requests.tr()));
    await _until(
      tester,
      () => find.byType(QuickRequestResultScreen).evaluate().isEmpty,
      'back to the queue',
    );
    expect(find.byType(QuickRequestsBody), findsOneWidget);
    await _until(tester, () => _queue(tester).requests.isEmpty,
        'confirmed request leaves the queue');
    await _end(tester);

    final s = await _mockState(tester);
    final r = _request151(s);
    expect(r['status'], 'confirmed');
    expect(r['order_id'], _orderId);
    expect(r['selected_offer_id'], _offerId);
    expect((r['pricing'] as Map)['total'], 250.0);
    expect((r['pricing'] as Map)['vat_value'], 32.61);
    expect(
      [for (final t in s['transitions'] as List) '${t['from']}→${t['to']}'],
      [
        'null→collecting_offers',
        'collecting_offers→awaiting_confirmation',
        'awaiting_confirmation→confirmed',
      ],
    );
    expect(s['violations'], isEmpty, reason: '${s['violations']}');
  }, skip: skip != null || _phase != 'accept');

  testWidgets('phase b4_dropped: if the backend drops paid requests from '
      'the queue, the open details screen still reaches Accept', (tester) async {
    await _http(tester, 'POST', '/__mock/reset');
    await _http(tester, 'POST', '/__mock/config',
        body: {'queue_includes_awaiting': false});
    const cust = 'mock-customer-token-7885';
    const cash = 'mock-cashier-token-329';
    await _http(tester, 'POST', '/mdq/end-user/v2/quick-requests', token: cust,
        body: {'user_id': 7885, 'duration': 60, 'service_at': 'h'});
    await _http(tester, 'POST',
        '/mdq/end-user/v2/center/quick-requests/151/offers?cashier_id=329',
        token: cash,
        body: {'price': 250, 'employee_id': 335, 'starts_at': _slot});

    await _login(tester);
    await _openQueue(tester);
    expect(_queue(tester).requests.map((r) => r.id), [_requestId]);
    await tester.tap(find.byType(QuickRequestCard));
    await _until(
      tester,
      () => find.byType(QuickRequestDetailsScreen).evaluate().isNotEmpty,
      'details',
    );

    await _http(tester, 'POST', '/mdq/end-user/v2/quick-requests/151/pay',
        token: cust,
        body: {'user_id': '7885', 'payment_method': 'c', 'offer_id': 79});
    await tester.pump(const Duration(seconds: 5));
    await _until(tester, () => _queue(tester).requests.isEmpty,
        'queue drops the paid request');

    final accept = find.descendant(
      of: find.byType(QuickRequestDetailsScreen),
      matching: find.text(LocaleKeys.accept.tr()),
    );
    await _until(tester, () => accept.evaluate().isNotEmpty,
        'Accept from the details status');
    expect(find.text(LocaleKeys.quick_request_closed.tr()), findsNothing);
    await tester.tap(accept);
    await _until(
      tester,
      () => find.byType(QuickRequestResultScreen).evaluate().isNotEmpty,
      'result screen',
    );
    await _end(tester);

    final r = _request151(await _mockState(tester));
    expect(r['status'], 'confirmed', reason: 'paid request was confirmed');
    expect(r['order_id'], _orderId);
    await _http(tester, 'POST', '/__mock/reset');
  }, skip: skip != null || _phase != 'b4_dropped');
}
