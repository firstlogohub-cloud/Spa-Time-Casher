// ignore_for_file: depend_on_referenced_packages
import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/navigation/controller/navigation_controller.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/navigation/navigation_shell_screen.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/data/models/today_order_response_model/today_bookings_response_model.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_order_details_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/get_today_orders_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_check_cashier_usecase.dart';
import 'package:spatime_cashier/features/bookings/domain/usecases/update_order_status_usecase.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_accept_response_model/quick_accept_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_reject_response_model/quick_reject_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_pricing/presentation/controllers/quick_request_pricing_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/request_time_limit.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/providers/bookings_providers.dart';
import 'package:spatime_cashier/features/home/presentation/controllers/home_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/my_ticket_response_model/my_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/repositories/my_ticketing_repository.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/add_cancel_ticket_reasons_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/get_my_ticketing_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/providers/my_ticketing_providers.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

const _orderId = 1266;
const _slot = '2026-11-02 10:30';

class _Hive extends Fake implements HiveService {
  int? cashierId = 329;
  int? centerId = 278;
  @override
  int? readCashierIdAsInt() => cashierId;
  @override
  int? readCenterIdAsInt() => centerId;
}

class _Bookings implements BookingsRepository {
  int serverStatus = 1;
  int listCalls = 0;
  int detailCalls = 0;
  final updates = <int>[];
  bool failList = false;
  bool failDetails = false;
  Map<String, dynamic> detailRow = const {};

  @override
  Future<Either<Failure, TodayBookingsResponseModel>> getTodayOrders(
    int centerId,
  ) async {
    listCalls++;
    if (failList) return const Left(ServerFailure(message: 'list down'));
    return Right(
      TodayBookingsResponseModel.fromJson({
        'order': [
          {'number': _orderId, 'order_type': 'c', 'status': serverStatus},
        ],
      }),
    );
  }

  @override
  Future<Either<Failure, BookingDetailsResponseModel>> getOrderDetails(
    int orderId,
  ) async {
    detailCalls++;
    if (failDetails) return const Left(ServerFailure(message: 'details down'));
    return Right(
      BookingDetailsResponseModel(
        todayOrder: [
          TodayOrder.fromJson({
            'number': orderId,
            'status': serverStatus,
            ...detailRow,
          }),
        ],
      ),
    );
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> updateOrderStatus(
    int orderId,
    int status,
  ) async {
    updates.add(status);
    serverStatus = status;
    return const Right(SuccessMessageModel(message: 'ok'));
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> orderCheckCashierCode(
    int orderId,
    String cashierCode,
    int status,
  ) async =>
      const Right(SuccessMessageModel(message: 'ok'));
}

class _Quick implements QuickRequestsRepository {
  int listCalls = 0;
  int detailsCalls = 0;
  int acceptCalls = 0;
  final listAnswers = <FutureOr<Either<Failure, QuickRequestsResponseModel>> Function()>[];
  Either<Failure, QuickAcceptResponseModel> acceptResult =
      Left(NetworkFailure());
  FutureOr<Either<Failure, QuickRequestDetailsResponseModel>> Function()
      details = () => const Right(
            QuickRequestDetailsResponseModel(
              data: QuickRequestModel(id: 151, status: 'collecting_offers'),
            ),
          );

  static Either<Failure, QuickRequestsResponseModel> queue(List<int> ids) =>
      Right(
        QuickRequestsResponseModel(
          data: QuickRequestsDataModel(
            requests: [
              for (final id in ids)
                QuickRequestModel(id: id, status: 'collecting_offers'),
            ],
          ),
        ),
      );

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(
    int cashierId,
  ) async {
    listCalls++;
    if (listAnswers.isNotEmpty) return listAnswers.removeAt(0)();
    return queue(const []);
  }

  @override
  Future<Either<Failure, QuickRequestDetailsResponseModel>>
      getQuickRequestDetails(int requestId, int cashierId) async {
    detailsCalls++;
    return details();
  }

  @override
  Future<Either<Failure, QuickSpecialistsResponseModel>>
      getQuickRequestSpecialists(int requestId, int cashierId) async =>
          const Right(
            QuickSpecialistsResponseModel(
              data: QuickSpecialistsDataModel(
                specialists: [
                  QuickSpecialistModel(id: 335, availability: 'now', slots: [_slot]),
                ],
              ),
            ),
          );

  @override
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) async =>
      const Right(QuickSendOfferResponseModel(message: 'sent'));

  @override
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(
    int requestId,
    int cashierId,
  ) async {
    acceptCalls++;
    return acceptResult;
  }

  @override
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(
    int requestId,
    int cashierId, {
    String? reason,
  }) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) =>
      throw UnimplementedError();
}

class _Tickets extends Fake implements MyTicketingRepository {
  int addCalls = 0;
  @override
  Future<Either<Failure, MyTicketResponseModel>> getMyTicket(int userId) async =>
      const Left(ServerFailure(message: 'unused'));

  @override
  Future<Either<Failure, void>> addCancelTicketReasons({
    required int orderId,
    required int userId,
    required int reasonId,
    required String ticketTitle,
  }) async {
    addCalls++;
    return const Right(null);
  }

  @override
  Future<Either<Failure, CancelTicketReasonsResponseModel>>
      getCancelTicketReasons() => throw UnimplementedError();

  @override
  Future<Either<Failure, TicketCommentsResponseModel>> getTicketComments(
    int ticketId,
  ) =>
      throw UnimplementedError();
}

ProviderContainer _bookingsContainer(_Bookings repo, _Hive hive) {
  final container = ProviderContainer(
    overrides: [
      hiveServiceProvider.overrideWithValue(hive),
      getTodayOrdersUseCaseProvider.overrideWithValue(GetTodayOrdersUseCase(repo)),
      getOrderDetailsUseCaseProvider.overrideWithValue(
        GetOrderDetailsUseCase(repo),
      ),
      updateOrderStatusUseCaseProvider.overrideWithValue(
        UpdateOrderStatusUseCase(repo),
      ),
      updateOrderCheckCashierUseCaseProvider.overrideWithValue(
        UpdateOrderCheckCashierUseCase(repo),
      ),
    ],
  );
  addTearDown(container.dispose);
  container.listen(bookingsControllerProvider, (_, __) {});
  return container;
}

ProviderContainer _quickContainer(_Quick repo, _Hive hive) {
  final container = ProviderContainer(
    overrides: [
      navigationControllerProvider.overrideWith(_OnBookingsTab.new),
      hiveServiceProvider.overrideWithValue(hive),
      getQuickRequestsUseCaseProvider.overrideWithValue(
        GetQuickRequestsUseCase(repo),
      ),
      getQuickRequestDetailsUseCaseProvider.overrideWithValue(
        GetQuickRequestDetailsUseCase(repo),
      ),
      getQuickRequestSpecialistsUseCaseProvider.overrideWithValue(
        GetQuickRequestSpecialistsUseCase(repo),
      ),
      sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(repo)),
      acceptQuickRequestUseCaseProvider.overrideWithValue(
        AcceptQuickRequestUseCase(repo),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

class _Home extends HomeController {
  @override
  HomeState build() => const HomeState();
  @override
  Future<void> loadHomeData() async {}
}

class _CountingBookings extends BookingsController {
  int refreshes = 0;
  @override
  BookingsState build() => const BookingsState();
  @override
  Future<void> refreshTodayOrdersSilently() async => refreshes++;
}

class _IdleQuickRequests extends QuickRequestsController {
  @override
  QuickRequestsState build() => const QuickRequestsState();
}


/// The queue is on screen: the Bookings bottom tab is the active one.
class _OnBookingsTab extends NavigationController {
  @override
  NavigationState build() =>
      const NavigationState(activeTab: NavigationTab.bookings);
}

void main() {
  group('A6 Accept and Reject re-check the booking first', () {
    Future<(ProviderContainer, _Bookings)> opened() async {
      final repo = _Bookings();
      final container = _bookingsContainer(repo, _Hive());
      await pumpEventQueue();
      await container
          .read(bookingsControllerProvider.notifier)
          .loadOrderDetails(_orderId, forceRefresh: true);
      return (container, repo);
    }

    test('a booking another cashier already accepted is not rejected', () async {
      final (container, repo) = await opened();
      repo.serverStatus = 3;

      final sent = await container
          .read(bookingsControllerProvider.notifier)
          .updateOrderStatus(_orderId, 2);

      expect(sent, isFalse);
      expect(repo.updates, isEmpty);
      final state = container.read(bookingsControllerProvider);
      expect(state.orderDetails.first?.status, 3);
      expect(state.orders.single.status, 3);
      expect(state.updateStatus, NetworkState.idle);
      expect(state.updatingStatus, isNull);
    });

    test('a booking the backend already rejected is not accepted', () async {
      final (container, repo) = await opened();
      repo.serverStatus = 2;
      expect(
        await container
            .read(bookingsControllerProvider.notifier)
            .updateOrderStatus(_orderId, 3),
        isFalse,
      );
      expect(repo.updates, isEmpty);
      expect(
        container.read(bookingsControllerProvider).orderDetails.first?.status,
        2,
      );
    });

    test('a still-pending booking is accepted once', () async {
      final (container, repo) = await opened();
      expect(
        await container
            .read(bookingsControllerProvider.notifier)
            .updateOrderStatus(_orderId, 3),
        isTrue,
      );
      expect(repo.updates, [3]);
    });

    test('if the check fails nothing is sent and the error is shown', () async {
      final (container, repo) = await opened();
      repo.failDetails = true;
      expect(
        await container
            .read(bookingsControllerProvider.notifier)
            .updateOrderStatus(_orderId, 3),
        isFalse,
      );
      expect(repo.updates, isEmpty);
      final state = container.read(bookingsControllerProvider);
      expect(state.updateStatus, NetworkState.error);
      expect(state.updateErrorMessage, 'details down');
    });
  });

  group('A7 booking details with a numeric total or a package list', () {
    test('a numeric total and a list of packages still parse', () {
      final order = TodayOrder.fromJson({
        'number': _orderId,
        'status': 3,
        'total': 172.5,
        'packages': [
          {'id': 4, 'name': 'Spa day'},
        ],
      });
      expect(order.total, '172.5');
      expect(order.packages, contains('Spa day'));
    });

    test('text values are kept as they are', () {
      final order = TodayOrder.fromJson({
        'number': _orderId,
        'total': '150.00',
        'packages': null,
      });
      expect(order.total, '150.00');
      expect(order.packages, isNull);
    });

    test('the details screen state loads a booking with a numeric total',
        () async {
      final repo = _Bookings()..detailRow = {'total': 99, 'packages': []};
      final container = _bookingsContainer(repo, _Hive());
      await container
          .read(bookingsControllerProvider.notifier)
          .loadOrderDetails(_orderId, forceRefresh: true);
      final state = container.read(bookingsControllerProvider);
      expect(state.detailsStatus, NetworkState.success);
      expect(state.orderDetails.first?.total, '99');
    });
  });

  group('A8 today\'s bookings refresh without a loading state', () {
    test('a silent refresh replaces the list and never shows loading',
        () async {
      final repo = _Bookings();
      final container = _bookingsContainer(repo, _Hive());
      await pumpEventQueue();
      expect(container.read(bookingsControllerProvider).orders.single.status, 1);

      repo.serverStatus = 3;
      final statuses = <NetworkState>[];
      container.listen(
        bookingsControllerProvider.select((s) => s.ordersStatus),
        (_, next) => statuses.add(next),
      );
      await container
          .read(bookingsControllerProvider.notifier)
          .refreshTodayOrdersSilently();

      expect(statuses, isNot(contains(NetworkState.loading)));
      expect(container.read(bookingsControllerProvider).orders.single.status, 3);
    });

    test('a failed silent refresh keeps the current list', () async {
      final repo = _Bookings();
      final container = _bookingsContainer(repo, _Hive());
      await pumpEventQueue();
      repo.failList = true;
      await container
          .read(bookingsControllerProvider.notifier)
          .refreshTodayOrdersSilently();
      final state = container.read(bookingsControllerProvider);
      expect(state.ordersStatus, NetworkState.success);
      expect(state.orders, hasLength(1));
    });

    test('no silent refresh before the list has loaded', () async {
      final repo = _Bookings()..failList = true;
      final container = _bookingsContainer(repo, _Hive());
      await pumpEventQueue();
      final calls = repo.listCalls;
      await container
          .read(bookingsControllerProvider.notifier)
          .refreshTodayOrdersSilently();
      expect(repo.listCalls, calls);
    });

    testWidgets('the app shell keeps bookings and quick requests running from '
        'the start and refreshes bookings every 30 s while visible',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await EasyLocalization.ensureInitialized();
      final bookings = _CountingBookings();
      var quickBuilt = false;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            homeControllerProvider.overrideWith(_Home.new),
            bookingsControllerProvider.overrideWith(() => bookings),
            quickRequestsControllerProvider.overrideWith(() {
              quickBuilt = true;
              return _IdleQuickRequests();
            }),
          ],
          child: EasyLocalization(
            supportedLocales: const [Locale('en'), Locale('ar')],
            path: 'unused-codegen-loader',
            startLocale: const Locale('en'),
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
      expect(quickBuilt, isTrue);
      expect(bookings.refreshes, 0);

      await tester.pump(const Duration(seconds: 30));
      expect(bookings.refreshes, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 30));
      expect(bookings.refreshes, 1, reason: 'no refresh in the background');

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump(const Duration(seconds: 30));
      expect(bookings.refreshes, 2);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 60));
      expect(bookings.refreshes, 2, reason: 'the timer stops with the shell');
    });
  });

  group('A9 quick requests: accept outcome, offline polling, stale polls', () {
    test('an accept whose answer was lost but which the backend confirmed is '
        'shown as accepted with its order', () async {
      final repo = _Quick()
        ..details = () => const Right(
              QuickRequestDetailsResponseModel(
                data: QuickRequestModel(
                  id: 151,
                  status: 'confirmed',
                  orderId: 1266,
                ),
              ),
            );
      final container = _quickContainer(repo, _Hive());
      final controller = container.read(quickRequestsControllerProvider.notifier);
      controller.stopPolling();

      final result = await controller.acceptRequest(151);
      expect(repo.acceptCalls, 1);
      expect(result?.data?.orderId, 1266);
      final state = container.read(quickRequestsControllerProvider);
      expect(state.actionError, isNull);
      expect(state.acceptingRequestId, isNull);
    });

    test('a failed accept the backend did not confirm keeps its error and is '
        'not sent again', () async {
      final repo = _Quick()
        ..acceptResult = const Left(ServerFailure(message: 'Already taken'));
      final container = _quickContainer(repo, _Hive());
      final controller = container.read(quickRequestsControllerProvider.notifier);
      controller.stopPolling();

      expect(await controller.acceptRequest(151), isNull);
      expect(repo.acceptCalls, 1);
      expect(repo.detailsCalls, 1);
      expect(
        container.read(quickRequestsControllerProvider).actionError,
        'Already taken',
      );
    });

    testWidgets('a poll held while offline gives up after the time limit and '
        'polling continues', (tester) async {
      final repo = _Quick();
      final held = Completer<Either<Failure, QuickRequestsResponseModel>>();
      final container = _quickContainer(repo, _Hive());
      container.listen(quickRequestsControllerProvider, (_, __) {});
      await tester.pump();
      final afterStart = repo.listCalls;

      repo.listAnswers.add(() => held.future);
      await tester.pump(QuickRequestsController.visibleInterval);
      expect(repo.listCalls, afterStart + 1);

      await tester.pump(const Duration(seconds: 30));
      expect(repo.listCalls, afterStart + 1, reason: 'still waiting');

      await tester.pump(quickRequestTimeLimit);
      await tester.pump(QuickRequestsController.visibleInterval);
      expect(repo.listCalls, greaterThan(afterStart + 1));

      container.read(quickRequestsControllerProvider.notifier).stopPolling();
      held.complete(_Quick.queue(const [1]));
      await tester.pump();
    });

    test('an older answer arriving after a newer one does not replace it',
        () async {
      final repo = _Quick();
      final container = _quickContainer(repo, _Hive());
      container.listen(quickRequestsControllerProvider, (_, __) {});
      await pumpEventQueue();
      final controller = container.read(quickRequestsControllerProvider.notifier);
      controller.stopPolling();

      final older = Completer<Either<Failure, QuickRequestsResponseModel>>();
      repo.listAnswers
        ..add(() => older.future)
        ..add(() => _Quick.queue(const [2]));
      final first = controller.loadRequests(forceRefresh: true);
      await controller.loadRequests(forceRefresh: true);
      older.complete(_Quick.queue(const [1]));
      await first;

      expect(
        container.read(quickRequestsControllerProvider).requests.map((r) => r.id),
        [2],
      );
    });
  });

  group('A10 Accept and Reject only for the chosen center', () {
    const mine = QuickRequestOfferModel(id: 79);
    const other = QuickRequestOfferModel(id: 80);

    test('another center\'s paid offer: no Accept or Reject', () {
      expect(
        QuickRequestFormatter.canConfirm(
          const QuickRequestModel(
            status: 'awaiting_confirmation',
            myOffer: mine,
            selectedOffer: other,
          ),
        ),
        isFalse,
      );
    });

    test('this center\'s paid offer, or offers not sent: Accept and Reject', () {
      for (final request in const [
        QuickRequestModel(
          status: 'awaiting_confirmation',
          myOffer: mine,
          selectedOffer: mine,
        ),
        QuickRequestModel(status: 'awaiting_confirmation', myOffer: mine),
        QuickRequestModel(status: 'awaiting_confirmation', selectedOffer: other),
        QuickRequestModel(status: 'awaiting_confirmation'),
      ]) {
        expect(QuickRequestFormatter.canConfirm(request), isTrue);
      }
    });

    test('not paid yet: no Accept or Reject', () {
      expect(
        QuickRequestFormatter.canConfirm(
          const QuickRequestModel(status: 'collecting_offers', myOffer: mine),
        ),
        isFalse,
      );
    });
  });

  group('A11 cancel ticket without a booking or a cashier', () {
    ProviderContainer ticketContainer(_Tickets repo, _Hive hive) {
      final container = ProviderContainer(
        overrides: [
          hiveServiceProvider.overrideWithValue(hive),
          getMyTicketingUseCaseProvider.overrideWithValue(
            GetMyTicketingUseCase(repo),
          ),
          addCancelTicketReasonsUseCaseProvider.overrideWithValue(
            AddCancelTicketReasonsUseCase(repo),
          ),
          bookingsControllerProvider.overrideWith(_CountingBookings.new),
        ],
      );
      addTearDown(container.dispose);
      container.listen(myTicketingControllerProvider, (_, __) {});
      return container;
    }

    Future<ProviderContainer> settled(_Tickets repo, _Hive hive) async {
      final container = ticketContainer(repo, hive);
      await pumpEventQueue();
      return container;
    }

    test('no booking selected: an error, not a crash or an endless spinner',
        () async {
      final repo = _Tickets();
      final container = await settled(repo, _Hive());
      await container
          .read(myTicketingControllerProvider.notifier)
          .addCancelTicketReasons(reasonId: 1, ticketTitle: 'late');
      final state = container.read(myTicketingControllerProvider);
      expect(state.addCancelTicketReasonsStatus, NetworkState.error);
      expect(state.errorMessage, L10n.unknownError);
      expect(repo.addCalls, 0);
    });

    test('no cashier: the ticket request stops loading', () async {
      final repo = _Tickets();
      final container = await settled(repo, _Hive()..cashierId = null);
      container.read(bookingsControllerProvider.notifier).selectOrderId(_orderId);
      await container
          .read(myTicketingControllerProvider.notifier)
          .addCancelTicketReasons(reasonId: 1, ticketTitle: 'late');
      expect(
        container.read(myTicketingControllerProvider).addCancelTicketReasonsStatus,
        NetworkState.error,
      );
      expect(repo.addCalls, 0);
    });

    test('with a booking and a cashier the ticket is sent once', () async {
      final repo = _Tickets();
      final container = await settled(repo, _Hive());
      container.read(bookingsControllerProvider.notifier).selectOrderId(_orderId);
      await container
          .read(myTicketingControllerProvider.notifier)
          .addCancelTicketReasons(reasonId: 1, ticketTitle: 'late');
      expect(repo.addCalls, 1);
      expect(
        container.read(myTicketingControllerProvider).addCancelTicketReasonsStatus,
        NetworkState.success,
      );
    });
  });

  group('A12 missing cashier on Send offer; code state on reload', () {
    test('Send offer without a cashier shows the session message', () async {
      final hive = _Hive();
      final container = _quickContainer(_Quick(), hive);
      final provider = quickRequestPricingControllerProvider(151);
      container.listen(provider, (_, __) {});
      await pumpEventQueue();
      final notifier = container.read(provider.notifier)
        ..onPriceChanged('250')
        ..selectSlot(335, _slot);
      hive.cashierId = null;

      expect(await notifier.sendOffer(), isNull);
      final state = container.read(provider);
      expect(state.sendStatus, NetworkState.error);
      expect(state.sendError, L10n.cashierSessionMissing);
    });

    test('opening a booking clears the last cashier-code result', () async {
      final repo = _Bookings()..serverStatus = 3;
      final container = _bookingsContainer(repo, _Hive());
      final notifier = container.read(bookingsControllerProvider.notifier);
      await notifier.updateOrderCheckCashierCode(_orderId, '4321', 5);
      expect(
        container.read(bookingsControllerProvider).cashierStatus,
        NetworkState.success,
      );
      await notifier.loadOrderDetails(_orderId, forceRefresh: true);
      expect(
        container.read(bookingsControllerProvider).cashierStatus,
        NetworkState.idle,
      );
    });
  });
}
