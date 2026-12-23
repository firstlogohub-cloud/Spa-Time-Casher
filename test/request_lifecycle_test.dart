// Request counts of the two lists the app shell keeps running: the quick
// request queue (GET v2/center/quick-requests, cashier.jwt + throttle:120,1)
// and today's orders (GET get_today_order?center_id=, cashier.jwt).
// spatime-backend (read 2026-11-25) counts every /mdq request from one IP
// against one throttle:60,1 bucket, the queue twice; a 429 carries
// Retry-After.
// ignore_for_file: depend_on_referenced_packages
import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/navigation/controller/navigation_controller.dart';
import 'package:spatime_cashier/core/navigation/navigation_shell_screen.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/network/request_pause.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/bookings/data/models/today_order_response_model/today_bookings_response_model.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_today_orders_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_tab_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/features/home/presentation/controllers/home_controller.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

/// The two answers the app logged (2026-11-25), client names masked there.
const _queueJson = {
  'status': true,
  'code': 'queue_loaded',
  'message': 'تم تحميل صف الطلبات.',
  'data': {'requests': <Object>[]},
};
const _todayJson = {
  'order': [
    {
      'number': 1285,
      'order_type': 'h',
      'status': 3,
      'date': '2026-11-25',
      'client': 'Sara'
    },
    {
      'number': 1286,
      'order_type': 'h',
      'status': 1,
      'date': '2026-11-25',
      'client': 'Mona'
    },
    {
      'number': 1287,
      'order_type': 'h',
      'status': 1,
      'date': '2026-11-25',
      'client': 'Huda'
    },
  ],
  'code': 812,
};

class _Hive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => 852;
  @override
  int? readCenterIdAsInt() => 278;
}

class _Home extends HomeController {
  @override
  HomeState build() => const HomeState();
  @override
  Future<void> loadHomeData() async {}
}

class _Queue extends Fake implements GetQuickRequestsUseCase {
  var calls = 0;
  var running = 0;
  var mostRunning = 0;
  var delay = Duration.zero;
  final answers = <Either<Failure, QuickRequestsResponseModel>>[];
  @override
  Future<Either<Failure, QuickRequestsResponseModel>> call(int id) async {
    calls++;
    running++;
    if (running > mostRunning) mostRunning = running;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    running--;
    if (answers.isNotEmpty) return answers.removeAt(0);
    return Right(
      QuickRequestsResponseModel(
        data: QuickRequestsDataModel.fromJson(
          Map<String, dynamic>.from(_queueJson['data']! as Map),
        ),
      ),
    );
  }
}

class _Today extends Fake implements GetTodayOrdersUseCase {
  var calls = 0;
  final answers = <Either<Failure, TodayBookingsResponseModel>>[];
  @override
  Future<Either<Failure, TodayBookingsResponseModel>> call(int id) async {
    calls++;
    if (answers.isNotEmpty) return answers.removeAt(0);
    return Right(TodayBookingsResponseModel.fromJson(_todayJson));
  }
}

class _Clock {
  DateTime value = DateTime(2026, 11, 25, 13);
  DateTime call() => value;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  late _Queue queue;
  late _Today today;
  late _Clock clock;
  late ProviderContainer container;

  Future<void> pumpShell(WidgetTester tester) async {
    queue = _Queue();
    today = _Today();
    clock = _Clock();
    container = ProviderContainer(
      overrides: [
        hiveServiceProvider.overrideWithValue(_Hive()),
        homeControllerProvider.overrideWith(_Home.new),
        getQuickRequestsUseCaseProvider.overrideWithValue(queue),
        getTodayOrdersUseCaseProvider.overrideWithValue(today),
        requestPauseProvider.overrideWithValue(RequestPause(now: clock.call)),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'unused-codegen-loader',
          startLocale: const Locale('ar'),
          saveLocale: false,
          assetLoader: const CodegenLoader(),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, child) => MaterialApp(
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              home: const NavigationShellScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> closeShell(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    container.dispose();
  }

  /// Time passes on the pause's clock and the test's timers together.
  Future<void> wait(WidgetTester tester, Duration d) async {
    for (var i = 0; i < d.inSeconds; i++) {
      clock.value = clock.value.add(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
    }
  }

  void showTab(NavigationTab tab) =>
      container.read(navigationControllerProvider.notifier).changeTab(tab);

  testWidgets('opening sends one request to each list, and rebuilds send none',
      (tester) async {
    await pumpShell(tester);
    expect(queue.calls, 1);
    expect(today.calls, 1);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(queue.calls, 1);
    expect(today.calls, 1);
    await closeShell(tester);
  });

  testWidgets('an empty queue is a loaded, empty queue: no extra request',
      (tester) async {
    await pumpShell(tester);
    final state = container.read(quickRequestsControllerProvider);
    expect(state.status, NetworkState.success);
    expect(state.requests, isEmpty);
    await wait(tester, const Duration(seconds: 59));
    expect(queue.calls, 1, reason: 'home tab: next poll at 60 s');
    await wait(tester, const Duration(seconds: 1));
    expect(queue.calls, 2);
    await closeShell(tester);
  });

  testWidgets(
      'a minute open, before 13 queue requests on every tab; now 2 on '
      'Home and 6 a minute on Bookings; today\'s orders 2 a minute', (
    tester,
  ) async {
    await pumpShell(tester);
    await wait(tester, const Duration(seconds: 60));
    expect(queue.calls, 2);
    expect(today.calls, 3);
    showTab(NavigationTab.bookings);
    await tester.pump();
    final queueBefore = queue.calls;
    final todayBefore = today.calls;
    await wait(tester, const Duration(seconds: 60));
    expect(queue.calls - queueBefore, 6);
    expect(today.calls - todayBefore, 2, reason: 'timed; the list is fresh');
    await closeShell(tester);
  });

  testWidgets(
      'today\'s 3 bookings show with an empty queue, and the queue '
      'failing does not hide them', (tester) async {
    await pumpShell(tester);
    showTab(NavigationTab.bookings);
    await tester.pump();
    await tester.pump();
    for (final n in ['1285', '1286', '1287']) {
      expect(find.textContaining(n), findsOneWidget, reason: n);
    }
    expect(container.read(bookingsControllerProvider).orders, hasLength(3));

    queue.answers.add(Left(ServerFailure(message: 'down', statusCode: 500)));
    await container
        .read(quickRequestsControllerProvider.notifier)
        .loadRequests(forceRefresh: true);
    await tester.pump();
    expect(container.read(quickRequestsControllerProvider).status,
        NetworkState.error);
    expect(container.read(bookingsControllerProvider).ordersStatus,
        NetworkState.success);
    expect(find.textContaining('1286'), findsOneWidget);
    await closeShell(tester);
  });

  testWidgets('refreshing one list does not load the other', (tester) async {
    await pumpShell(tester);
    await container
        .read(quickRequestsControllerProvider.notifier)
        .loadRequests(forceRefresh: true);
    expect((queue.calls, today.calls), (2, 1));
    await container
        .read(bookingsControllerProvider.notifier)
        .loadTodayOrders(forceRefresh: true);
    expect((queue.calls, today.calls), (2, 2));
    await closeShell(tester);
  });

  testWidgets(
      'switching sub-tabs sends nothing; coming back to Bookings '
      'refreshes only the sub-tab shown', (tester) async {
    await pumpShell(tester);
    showTab(NavigationTab.bookings);
    await tester.pump();
    expect((queue.calls, today.calls), (1, 1), reason: 'loaded at start');
    for (var i = 0; i < 3; i++) {
      container
          .read(bookingsTabControllerProvider.notifier)
          .select(BookingsTab.quickRequests);
      await tester.pump();
      container
          .read(bookingsTabControllerProvider.notifier)
          .select(BookingsTab.today);
      await tester.pump();
    }
    expect((queue.calls, today.calls), (1, 1));
    showTab(NavigationTab.home);
    await tester.pump();
    showTab(NavigationTab.bookings);
    await tester.pump();
    expect((queue.calls, today.calls), (1, 2), reason: 'Today is shown');
    await closeShell(tester);
  });

  testWidgets('a poll waits while a load is on its way: never two at once', (
    tester,
  ) async {
    await pumpShell(tester);
    showTab(NavigationTab.bookings);
    await tester.pump();
    queue.delay = const Duration(seconds: 25);
    unawaited(
      container
          .read(quickRequestsControllerProvider.notifier)
          .loadRequests(forceRefresh: true),
    );
    await wait(tester, const Duration(seconds: 60));
    expect(queue.mostRunning, 1);
    queue.delay = Duration.zero;
    await wait(tester, const Duration(seconds: 30));
    await closeShell(tester);
  });

  testWidgets(
      '429 with Retry-After 30: no queue poll and no orders refresh '
      'for 30 s, then polling goes on', (tester) async {
    await pumpShell(tester);
    showTab(NavigationTab.bookings);
    await tester.pump();
    queue.answers.add(
      const Left(TooManyRequestsFailure(message: 'x', retryAfterSeconds: 30)),
    );
    await wait(tester, QuickRequestsController.visibleInterval);
    final queueAt429 = queue.calls;
    final todayAt429 = today.calls;
    expect(container.read(requestPauseProvider).active, isTrue);

    await wait(tester, const Duration(seconds: 29));
    expect(queue.calls, queueAt429);
    expect(today.calls, todayAt429);

    await wait(tester, const Duration(seconds: 11));
    expect(queue.calls, greaterThan(queueAt429));
    expect(container.read(requestPauseProvider).active, isFalse);
    await closeShell(tester);
  });

  testWidgets(
      '429 while pulling to refresh: the wait is shown, nothing more '
      'is sent until it is over', (tester) async {
    await pumpShell(tester);
    queue.answers.add(const Left(TooManyRequestsFailure(message: 'wait')));
    final controller = container.read(quickRequestsControllerProvider.notifier);
    await controller.loadRequests(forceRefresh: true);
    expect(queue.calls, 2);
    await controller.loadRequests(forceRefresh: true);
    await controller.loadRequests(forceRefresh: true);
    expect(queue.calls, 2, reason: '5 s backoff without Retry-After');
    expect(container.read(quickRequestsControllerProvider).status,
        NetworkState.error);
    await wait(tester, const Duration(seconds: 5));
    await controller.loadRequests(forceRefresh: true);
    expect(queue.calls, 3);
    await closeShell(tester);
  });

  testWidgets('closing the shell stops both timers', (tester) async {
    await pumpShell(tester);
    showTab(NavigationTab.bookings);
    await tester.pump();
    await closeShell(tester);
    final calls = (queue.calls, today.calls);
    await tester.pump(const Duration(minutes: 5));
    expect((queue.calls, today.calls), calls);
  });

  group('parsing', () {
    test('queue_loaded with requests: [] is a successful empty queue', () {
      final data = QuickRequestsDataModel.fromJson(
        Map<String, dynamic>.from(_queueJson['data']! as Map),
      );
      expect(data.requests, isEmpty);
    });

    test('today orders: 1285, 1286, 1287 with every field', () {
      final orders = TodayBookingsResponseModel.fromJson(_todayJson).order!;
      expect(orders.map((o) => o.number), [1285, 1286, 1287]);
      expect(orders.map((o) => o.status), [3, 1, 1]);
      expect(orders.first.orderType, 'h');
      expect(orders.first.date, '2026-11-25');
      expect(orders.first.client, 'Sara');
    });

    test('HTTP 429 keeps the Retry-After seconds', () {
      final failure = mapExceptionToFailure(
        handleDioError(
          DioException(
            type: DioExceptionType.badResponse,
            requestOptions:
                RequestOptions(path: '/end-user/v2/center/quick-requests'),
            response: Response(
              statusCode: 429,
              data: {'message': 'Too Many Attempts.'},
              headers: Headers.fromMap({
                'retry-after': ['17'],
              }),
              requestOptions: RequestOptions(path: '/x'),
            ),
          ),
        ),
      );
      expect(failure, isA<TooManyRequestsFailure>());
      expect((failure as TooManyRequestsFailure).retryAfterSeconds, 17);
      expect(failure.statusCode, 429);
    });

    test('backoff without Retry-After: 5, 10, 20, 40, then 60 s', () {
      expect(
        [1, 2, 3, 4, 5, 8].map((n) => RequestPause.backoff(n).inSeconds),
        [5, 10, 20, 40, 60, 60],
      );
    });
  });
}
