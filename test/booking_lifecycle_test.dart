// ignore_for_file: depend_on_referenced_packages
import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:spatime_cashier/features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/data/repositories/bookings_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_order_details_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_today_orders_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_check_cashier_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_status_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/booking_cancel/presentation/screens/booking_cancel_screen.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/screens/booking_Complete_screen.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/screens/booking_Confirm_screen.dart';
import 'package:spatime_cashier/features/bookings/features/booking_details/presentation/screens/booking_details_screen.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/bookings_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

const _orderId = 1266;

const _buttons = {
  'ar': (accept: 'قبول', cancel: 'إلغاء'),
  'en': (accept: 'Accept', cancel: 'Cancel'),
};

const _labels = {
  'ar': {
    1: 'قيد الانتظار',
    2: 'مرفوض',
    3: 'مقبول',
    4: 'مدفوع',
    5: 'مكتمل',
    6: 'ملغى',
    7: 'مسترد',
  },
  'en': {
    1: 'Pending',
    2: 'Rejected',
    3: 'Accepted',
    4: 'Paid',
    5: 'Completed',
    6: 'Cancelled',
    7: 'Refunded',
  },
};

class _Storage extends Fake implements SecureStorageService {
  @override
  Future<String?> readToken() async => 'jwt-cashier';
}

class _Hive extends Fake implements HiveService {
  @override
  int? readCenterIdAsInt() => 278;
}

class _Backend implements HttpClientAdapter {
  _Backend({this.status = 1, this.rows = 1});

  final int rows;

  int status;
  bool failUpdates = false;
  bool failDetails = false;
  bool faultsOnlyAfterUpdate = false;
  bool failList = false;
  bool holdUpdates = false;

  /// Details of these orders wait until the test completes them.
  final holdDetails = <int, Completer<void>>{};

  /// The next list answer waits for this, and keeps the status it read first.
  Completer<void>? holdNextList;
  Duration updateDelay = Duration.zero;

  final updates = <Map<String, dynamic>>[];
  var detailFetches = 0;
  var listFetches = 0;
  var codeChecks = 0;

  bool acceptedAt = false;
  bool rejectedAt = false;
  bool customerNotified = false;
  bool refundAttempted = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path.endsWith(ApiEndpoints.updateOrderStatus)) {
      final data = options.data is String
          ? jsonDecode(options.data as String) as Map<String, dynamic>
          : Map<String, dynamic>.from(options.data as Map);
      updates.add(data);
      if (updateDelay > Duration.zero) await Future.delayed(updateDelay);
      if (failUpdates) {
        return _json({'message': 'Server Error', 'code': 627}, 500);
      }
      status = data['status'] as int;
      if (status == 2) {
        rejectedAt = customerNotified = refundAttempted = true;
      } else if (status == 3) {
        acceptedAt = customerNotified = true;
      } else if (status == 5) {
        customerNotified = true;
      }
      return _json({'message': 'status_updated', 'code': 625});
    }
    if (options.path.endsWith(ApiEndpoints.updateOrderCashierCode)) {
      codeChecks++;
      if (holdUpdates) await Future.delayed(const Duration(milliseconds: 60));
      if (options.queryParameters['cashier_code'] != '4321') {
        return _json({'message': 'failed', 'code': 839}, 500);
      }
      status = options.queryParameters['status'] as int;
      customerNotified = true;
      return _json({'message': 'success', 'code': 840});
    }
    if (options.path.endsWith(ApiEndpoints.getTodayOrder)) {
      listFetches++;
      if (failList) {
        return _json({'error': 'Server Error', 'code': 814}, 500);
      }
      final listed = status;
      final hold = holdNextList;
      holdNextList = null;
      if (hold != null) await hold.future;
      return _json({
        'order': [
          for (var i = 0; i < rows; i++)
            {
              'number': _orderId + i,
              'order_type': 'c',
              'status': listed,
              'date': '2026-11-09',
              'client': 'Client',
            },
        ],
        'code': 812,
      });
    }
    if (options.path.endsWith(ApiEndpoints.getOrderDetails)) {
      detailFetches++;
      final id = options.queryParameters['order_id'] as int;
      final faulty = !faultsOnlyAfterUpdate || updates.isNotEmpty;
      if (faulty) await holdDetails[id]?.future;
      if (failDetails && faulty) {
        return _json({'error': 'Server Error', 'code': 814}, 500);
      }
      return _json({
        'today_order': [
          {
            'number': id,
            'order_type': 'c',
            'status': status,
            'date': '2026-11-09',
            'client': 'Client',
            'mobile_no': '0500000000',
            'payment_method': 'c',
            'total': '150.00',
            'ticket_id': null,
            'reason': null,
          },
          {
            'packages': null,
            'services': {
              'id': 1,
              'name': {'ar': 'مساج', 'en': 'Massage'},
            },
            'employees': {
              'id': 2,
              'name': {'ar': 'سارة', 'en': 'Sara'},
              'photo': null,
              'photo_url': null,
            },
            'start_time': '20:00:00',
            'end_time': '20:45:00',
          },
        ],
        'code': 812,
      });
    }
    return _json({'message': 'unexpected ${options.path}'}, 404);
  }

  ResponseBody _json(Map<String, Object?> body, [int code = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        code,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

ProviderContainer _container(_Backend backend) {
  final storage = _Storage();
  final repository = BookingsRepositoryImpl(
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
  return ProviderContainer(
    overrides: [
      hiveServiceProvider.overrideWithValue(_Hive()),
      getTodayOrdersUseCaseProvider.overrideWithValue(
        GetTodayOrdersUseCase(repository),
      ),
      getOrderDetailsUseCaseProvider.overrideWithValue(
        GetOrderDetailsUseCase(repository),
      ),
      updateOrderStatusUseCaseProvider.overrideWithValue(
        UpdateOrderStatusUseCase(repository),
      ),
      updateOrderCheckCashierUseCaseProvider.overrideWithValue(
        UpdateOrderCheckCashierUseCase(repository),
      ),
    ],
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }
}

Future<ProviderContainer> _pumpList(
  WidgetTester tester,
  _Backend backend, {
  String code = 'en',
}) async {
  tester.view.physicalSize = const Size(414 * 3, 896 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final container = _container(backend);
  addTearDown(container.dispose);

  GoRoute route(String path, Widget Function(int id) screen) => GoRoute(
    path: path,
    builder: (_, state) => screen(state.extra as int),
  );

  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const Scaffold(body: BookingsBody()),
      ),
      route(AppRoutes.bookingDetails, (id) => BookingDetailsScreen(orderId: id)),
      route(AppRoutes.bookingConfirm, (id) => BookingConfirmScreen(orderId: id)),
      route(AppRoutes.bookingCancel, (id) => BookingCancelScreen(orderId: id)),
      route(
        AppRoutes.bookingComplete,
        (id) => BookingCompleteScreen(orderId: id),
      ),
    ],
  );
  addTearDown(router.dispose);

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
          builder: (context, _) => MaterialApp.router(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            routerConfig: router,
          ),
        ),
      ),
    ),
  );
  await _settle(tester);
  return container;
}

Future<void> _openCard(WidgetTester tester) async {
  await tester.tap(find.textContaining('#$_orderId').first);
  await _settle(tester);
}

Future<void> _tapThenSettle(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await _settle(tester);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    useWesternDigits();
  });

  group('booking card labels and date', () {
    for (final code in const ['ar', 'en']) {
      for (final entry in _labels[code]!.entries) {
        testWidgets('$code: status ${entry.key} shows ${entry.value}', (
          tester,
        ) async {
          await _pumpList(tester, _Backend(status: entry.key), code: code);
          expect(find.text(entry.value), findsOneWidget);
        });
      }
    }

    testWidgets('en: the card shows the appointment date', (tester) async {
      await _pumpList(tester, _Backend());
      expect(find.textContaining('9 Nov 2026'), findsOneWidget);
    });

    testWidgets('ar: the date has Western digits and no time', (tester) async {
      await _pumpList(tester, _Backend(), code: 'ar');
      final date = find.textContaining('نوفمبر 2026');
      expect(date, findsOneWidget);
      expect(tester.widget<Text>(date).data, contains('9 نوفمبر 2026'));
    });
  });

  group('accept (simulated backend)', () {
    testWidgets('sends status 3, and the next list fetch shows Accepted', (
      tester,
    ) async {
      final backend = _Backend();
      final container = await _pumpList(tester, backend);
      await _openCard(tester);

      await _tapThenSettle(tester, 'Accept');

      expect(backend.updates, [
        {'order_id': _orderId, 'status': 3},
      ]);
      expect(backend.status, 3);
      expect(backend.acceptedAt, isTrue);
      expect(backend.customerNotified, isTrue);
      expect(find.byType(BookingConfirmScreen), findsOneWidget);

      await tester.runAsync(
        () => container
            .read(bookingsControllerProvider.notifier)
            .loadTodayOrders(forceRefresh: true),
      );
      expect(container.read(bookingsControllerProvider).orders.single.status, 3);
    });

    testWidgets('a second tap during the request sends nothing', (tester) async {
      final backend = _Backend()
        ..updateDelay = const Duration(milliseconds: 60);
      await _pumpList(tester, backend);
      await _openCard(tester);

      await tester.tap(find.text('Accept'));
      await tester.pump();
      await tester.tap(find.text('Cancel'), warnIfMissed: false);
      await _settle(tester);

      expect(backend.updates, hasLength(1));
    });

    testWidgets('a server error stays on the card and changes nothing', (
      tester,
    ) async {
      final backend = _Backend()..failUpdates = true;
      final container = await _pumpList(tester, backend);
      await _openCard(tester);

      await _tapThenSettle(tester, 'Accept');

      expect(backend.status, 1);
      expect(find.byType(BookingConfirmScreen), findsNothing);
      expect(find.byType(BookingDetailsScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
      final state = container.read(bookingsControllerProvider);
      expect(state.orderDetails.first?.status, 1);
      expect(state.orders.single.status, 1);
      expect(state.updatingStatus, isNull);
      backend.failUpdates = false;
      await _tapThenSettle(tester, 'Accept');
      expect(backend.status, 3);
    });
  });

  group('the Cancel button (simulated backend)', () {
    testWidgets('sends the rejection status 2, not 6', (tester) async {
      final backend = _Backend();
      await _pumpList(tester, backend);
      await _openCard(tester);

      await _tapThenSettle(tester, 'Cancel');

      // Status 2 is the backend's rejection: it stamps rejected_at, notifies
      // the customer and attempts the refund. Status 6 did none of these.
      expect(backend.updates, [
        {'order_id': _orderId, 'status': 2},
      ]);
      expect(backend.status, 2);
      expect(backend.rejectedAt, isTrue);
      expect(backend.customerNotified, isTrue);
      expect(backend.refundAttempted, isTrue);
      expect(find.byType(BookingCancelScreen), findsOneWidget);
    });

    testWidgets('a repeated tap sends one request', (tester) async {
      final backend = _Backend()
        ..updateDelay = const Duration(milliseconds: 30);
      await _pumpList(tester, backend);
      await _openCard(tester);

      await tester.tap(find.text('Cancel'));
      await tester.tap(find.text('Cancel'), warnIfMissed: false);
      await _settle(tester);

      expect(backend.updates, [
        {'order_id': _orderId, 'status': 2},
      ]);
    });
  });

  for (final code in const ['ar', 'en']) {
    final labels = _labels[code]!;
    final buttons = _buttons[code]!;

    group('finding 3: actions follow the status ($code)', () {
      testWidgets('a pending booking offers Accept and Cancel', (tester) async {
        await _pumpList(tester, _Backend(), code: code);
        await _openCard(tester);
        expect(find.text(labels[1]!), findsOneWidget);
        expect(find.text(buttons.accept), findsOneWidget);
        expect(find.text(buttons.cancel), findsOneWidget);
      });

      for (final status in const [2, 3, 4, 5, 6, 7]) {
        testWidgets('status $status offers no action on the details card', (
          tester,
        ) async {
          final backend = _Backend(status: status);
          await _pumpList(tester, backend, code: code);
          GoRouter.of(tester.element(find.byType(BookingsBody))).push(
            AppRoutes.bookingDetails,
            extra: _orderId,
          );
          await _settle(tester);

          expect(find.byType(BookingDetailsScreen), findsOneWidget);
          expect(find.text(labels[status]!), findsOneWidget);
          expect(find.text(buttons.accept), findsNothing);
          expect(find.text(buttons.cancel), findsNothing);
        });
      }

      testWidgets('going back after Accept does not offer Cancel again', (
        tester,
      ) async {
        final backend = _Backend();
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        await _tapThenSettle(tester, buttons.accept);

        await tester.tap(find.byType(BackButton));
        await _settle(tester);

        expect(find.byType(BookingDetailsScreen), findsOneWidget);
        expect(find.text(labels[3]!), findsOneWidget);
        expect(find.text(buttons.cancel), findsNothing);
        expect(backend.updates, hasLength(1));
      });

      testWidgets('a booking cancelled meanwhile offers no code entry', (
        tester,
      ) async {
        final backend = _Backend(status: 3);
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        expect(find.byType(TextFormField), findsOneWidget);
        await tester.tap(find.byType(BackButton));
        await _settle(tester);

        // The customer cancels after the list was fetched.
        backend.status = 6;
        await _openCard(tester);

        expect(find.byType(BookingConfirmScreen), findsOneWidget);
        expect(find.byType(TextFormField), findsNothing);
        expect(find.text(labels[6]!), findsOneWidget);
      });
    });

    group('finding 7: fresh details after an action ($code)', () {
      testWidgets('Accept: fresh details and one request', (tester) async {
        final backend = _Backend();
        final container = await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        final before = backend.detailFetches;

        await _tapThenSettle(tester, buttons.accept);

        expect(backend.detailFetches, before + 2);
        final state = container.read(bookingsControllerProvider);
        expect(state.orderDetails.first?.status, 3);
        expect(state.orders.single.status, 3);
      });

      testWidgets('Cancel: the next screen shows the new status', (
        tester,
      ) async {
        await _pumpList(tester, _Backend(), code: code);
        await _openCard(tester);

        await _tapThenSettle(tester, buttons.cancel);

        expect(find.byType(BookingCancelScreen), findsOneWidget);
        expect(find.text(labels[2]!), findsOneWidget);
        expect(find.text(labels[1]!), findsNothing);
      });

      testWidgets('Complete: new status, then back to a fresh list', (
        tester,
      ) async {
        final backend = _Backend(status: 3);
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);

        await tester.enterText(find.byType(TextFormField), '4321');
        await tester.tap(find.text(code == 'ar' ? 'حفظ' : 'Save'));
        await _settle(tester);

        expect(find.byType(BookingCompleteScreen), findsOneWidget);
        expect(find.text(labels[5]!), findsOneWidget);
        expect(backend.status, 5);

        await tester.tap(find.byType(BackButton));
        await _settle(tester);

        expect(find.byType(BookingsBody), findsOneWidget);
        expect(find.text(labels[5]!), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('Accept through Complete and all the way back', (
        tester,
      ) async {
        final backend = _Backend();
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        await _tapThenSettle(tester, buttons.accept);
        await tester.enterText(find.byType(TextFormField), '4321');
        await tester.tap(find.text(code == 'ar' ? 'حفظ' : 'Save'));
        await _settle(tester);
        expect(find.byType(BookingCompleteScreen), findsOneWidget);

        await tester.tap(find.byType(BackButton));
        await _settle(tester);
        expect(find.byType(BookingDetailsScreen), findsOneWidget);
        expect(find.text(buttons.accept), findsNothing);

        await tester.tap(find.byType(BackButton));
        await _settle(tester);
        expect(tester.takeException(), isNull);
        expect(find.byType(BookingsBody), findsOneWidget);
        expect(find.text(labels[5]!), findsOneWidget);
      });

      testWidgets('reopening a booking reads it again', (tester) async {
        final backend = _Backend();
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        await tester.tap(find.byType(BackButton));
        await _settle(tester);

        // Changes after the list was fetched, so the card still says Pending.
        backend.status = 2;
        await _openCard(tester);

        expect(find.byType(BookingDetailsScreen), findsOneWidget);
        expect(find.text(labels[2]!), findsOneWidget);
        expect(find.text(buttons.accept), findsNothing);
      });

      testWidgets('a failed reload shows the error, then retries', (
        tester,
      ) async {
        final backend = _Backend();
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        backend.faultsOnlyAfterUpdate = true;
        backend.failDetails = true;

        await _tapThenSettle(tester, buttons.accept);

        // The action succeeded, but no stale details are shown as current.
        expect(backend.status, 3);
        expect(find.byType(BookingConfirmScreen), findsOneWidget);
        expect(find.byType(TextFormField), findsNothing);
        expect(find.byType(CustomErrorView), findsOneWidget);

        backend.failDetails = false;
        await tester.tap(
          find.descendant(
            of: find.byType(CustomErrorView),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          ),
        );
        await _settle(tester);
        expect(find.byType(CustomErrorView), findsNothing);
        expect(find.byType(TextFormField), findsOneWidget);
      });

      testWidgets('the reload shows loading, not the old status', (
        tester,
      ) async {
        final backend = _Backend();
        await _pumpList(tester, backend, code: code);
        await _openCard(tester);
        final hold = Completer<void>();
        backend.faultsOnlyAfterUpdate = true;
        backend.holdDetails[_orderId] = hold;

        await _tapThenSettle(tester, buttons.cancel);

        expect(find.byType(BookingCancelScreen), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text(labels[1]!), findsNothing);

        hold.complete();
        backend.holdDetails.clear();
        await _settle(tester);
        expect(find.text(labels[2]!), findsOneWidget);
      });
    });
  }

  group('performance: the Today list', () {
    ScrollPosition position(WidgetTester tester) => tester
        .state<ScrollableState>(
          find.descendant(
            of: find.byType(BookingsBody),
            matching: find.byType(Scrollable),
          ),
        )
        .position;

    testWidgets('opening and accepting a booking barely rebuilds the list', (
      tester,
    ) async {
      var rebuilds = 0;
      debugOnRebuildDirtyWidget = (element, _) {
        if (element.widget is BookingsBody) rebuilds++;
      };
      addTearDown(() => debugOnRebuildDirtyWidget = null);
      await _pumpList(tester, _Backend());
      rebuilds = 0;

      await _openCard(tester);
      await _tapThenSettle(tester, 'Accept');

      debugPrint('MEASURE list rebuilds behind open+accept: $rebuilds');
      // One for the accepted row, none for the details traffic.
      expect(rebuilds, lessThanOrEqualTo(1));
    });

    testWidgets('coming back keeps the scroll position, with one request', (
      tester,
    ) async {
      final backend = _Backend(rows: 200);
      await _pumpList(tester, backend);
      await tester.drag(find.byType(BookingsBody), const Offset(0, -1500));
      await _settle(tester);
      final offset = position(tester).pixels;
      expect(offset, greaterThan(1000));
      final fetches = backend.listFetches;

      await tester.tap(find.byType(OrderCard).hitTestable().first);
      await _settle(tester);
      await tester.tap(find.byType(BackButton));
      await _settle(tester);

      final after = position(tester).pixels;
      debugPrint('MEASURE scroll offset before=$offset after=$after');
      expect(backend.listFetches, fetches + 1);
      expect(after, offset);
    });

    testWidgets('a failed refresh shows the error, not old rows', (
      tester,
    ) async {
      final backend = _Backend();
      final container = await _pumpList(tester, backend);
      backend.failList = true;
      await tester.runAsync(
        () => container
            .read(bookingsControllerProvider.notifier)
            .loadTodayOrders(forceRefresh: true),
      );
      await tester.pump();
      expect(find.byType(CustomErrorView), findsOneWidget);
      expect(find.byType(OrderCard), findsNothing);

      backend.failList = false;
      await tester.runAsync(
        () => container
            .read(bookingsControllerProvider.notifier)
            .loadTodayOrders(forceRefresh: true),
      );
      await tester.pump();
      expect(find.byType(OrderCard), findsOneWidget);
    });

    testWidgets('tapping the tab during a load adds no request', (
      tester,
    ) async {
      final backend = _Backend();
      final container = await _pumpList(tester, backend);
      final first = backend.listFetches;
      final notifier = container.read(bookingsControllerProvider.notifier);

      await tester.runAsync(() async {
        // Made here: a completer from the test's fake zone would only
        // complete on the next pump.
        final hold = Completer<void>();
        backend.holdNextList = hold;
        final calls = [notifier.loadTodayOrders(forceRefresh: true)];
        await Future<void>.delayed(const Duration(milliseconds: 20));
        calls
          ..add(notifier.loadTodayOrders())
          ..add(notifier.loadTodayOrders());
        await Future<void>.delayed(const Duration(milliseconds: 20));
        hold.complete();
        await Future.wait(calls);
      });

      debugPrint(
        'MEASURE list requests, refresh + 2 tab taps: '
        '${backend.listFetches - first}',
      );
      expect(backend.listFetches - first, 1);
    });

    testWidgets('requests for open, accept and back', (tester) async {
      final backend = _Backend();
      await _pumpList(tester, backend);
      final lists = backend.listFetches;
      await _openCard(tester);
      await _tapThenSettle(tester, 'Accept');
      await tester.tap(find.byType(BackButton));
      await _settle(tester);
      await tester.tap(find.byType(BackButton));
      await _settle(tester);
      debugPrint(
        'MEASURE open+accept+back+back: details=${backend.detailFetches} '
        'updates=${backend.updates.length} lists=${backend.listFetches - lists}',
      );
    });

    testWidgets('1000 rows build only what is on screen', (tester) async {
      await _pumpList(tester, _Backend(rows: 1000));
      final built = find.byType(OrderCard).evaluate().length;
      debugPrint('MEASURE cards built for 1000 rows: $built');
      expect(built, lessThan(30));
    });
  });

  group('repeated actions and rapid navigation', () {
    late _Backend backend;
    late ProviderContainer container;
    late BookingsController notifier;

    setUp(() async {
      backend = _Backend();
      container = _container(backend);
      addTearDown(container.dispose);
      container.listen(bookingsControllerProvider, (_, __) {});
      notifier = container.read(bookingsControllerProvider.notifier);
      await Future<void>.delayed(const Duration(milliseconds: 20));
    });

    test('a repeated status call sends one request', () async {
      backend.updateDelay = const Duration(milliseconds: 30);
      final results = await Future.wait([
        notifier.updateOrderStatus(_orderId, 3),
        notifier.updateOrderStatus(_orderId, 6),
      ]);
      expect(backend.updates, [
        {'order_id': _orderId, 'status': 3},
      ]);
      expect(results, [true, false]);
      expect(backend.status, 3);
    });

    test('a repeated code check sends one request', () async {
      backend.holdUpdates = true;
      await Future.wait([
        notifier.updateOrderCheckCashierCode(_orderId, '4321', 5),
        notifier.updateOrderCheckCashierCode(_orderId, '4321', 5),
      ]);
      expect(backend.codeChecks, 1);
    });

    test('a late answer for an old booking does not replace the new one', () async {
      final slow = Completer<void>();
      backend.holdDetails[1] = slow;

      final first = notifier.loadOrderDetails(1, forceRefresh: true);
      await notifier.loadOrderDetails(2, forceRefresh: true);
      slow.complete();
      await first;

      final state = container.read(bookingsControllerProvider);
      expect(state.orderId, 2);
      expect(state.orderDetails.first?.number, 2);
    });

    test('a late list answer does not replace a newer one', () async {
      final slow = Completer<void>();
      backend.holdNextList = slow;
      final first = notifier.loadTodayOrders(forceRefresh: true);
      await Future<void>.delayed(const Duration(milliseconds: 10));

      backend.status = 3;
      await notifier.loadTodayOrders(forceRefresh: true);
      slow.complete();
      await first;

      expect(container.read(bookingsControllerProvider).orders.single.status, 3);
    });
  });
}
