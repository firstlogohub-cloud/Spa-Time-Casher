
import '../../../../core/network/request_pause.dart';
import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers/core_providers.dart';
import '../../../../core/constants/enums.dart';

import '../../../home/presentation/providers/home_providers.dart';
import '../../data/models/book_details_response_model/booking_details_response_model.dart';
import '../../data/models/today_order_response_model/today_bookings_response_model.dart';
import '../providers/bookings_providers.dart';
import '../utills/order_utils.dart';

part 'bookings_state.dart';
part 'bookings_controller.freezed.dart';
part 'bookings_controller.g.dart';

@riverpod
class BookingsController extends _$BookingsController {
  // Only the latest request of each kind may update the state.
  int _ordersLoad = 0;
  int _detailsLoad = 0;

  bool _disposed = false;

  @override
  BookingsState build() {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    Future.microtask(() => loadTodayOrders());
    return const BookingsState();
  }

  Future<void> refreshTodayOrdersSilently() async {
    if (_disposed || state.ordersStatus != NetworkState.success) return;
    // The server asked to wait (HTTP 429); the next refresh after it asks.
    final pause = ref.read(requestPauseProvider);
    if (pause.active) return;
    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    if (centerId == null) return;

    final load = ++_ordersLoad;
    final result = await ref.read(getTodayOrdersUseCaseProvider)(centerId);
    result.fold(pause.record, (_) => pause.clear());
    if (_disposed || load != _ordersLoad) return;

    result.fold(
      (_) {},
      (data) {
        state = state.copyWith(
          ordersStatus: NetworkState.success,
          orders: data.order ?? [],
        );
      },
    );
  }

  Future<void> loadTodayOrders({bool forceRefresh = false}) async {
    // Without force, a list already loaded or loading is good enough.
    if (!forceRefresh &&
        (state.ordersStatus == NetworkState.success ||
            state.ordersStatus == NetworkState.loading)) {
      return;
    }

    state = state.copyWith(
      ordersStatus: NetworkState.loading,
      errorMessage: null,
    );

    final load = ++_ordersLoad;
    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();

    if (centerId == null) {
      state = state.copyWith(
        ordersStatus: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }

    final pause = ref.read(requestPauseProvider);
    final result = await ref.read(getTodayOrdersUseCaseProvider)(centerId);
    result.fold(pause.record, (_) => pause.clear());
    if (load != _ordersLoad) return;

    result.fold(
      (failure) {
        state = state.copyWith(
          ordersStatus: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (data) {
        state = state.copyWith(
          ordersStatus: NetworkState.success,
          orders: data.order ?? [],
        );
      },
    );
  }

  Future<void> loadOrderDetails(int orderId, {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        state.detailsStatus == NetworkState.success &&
        state.orderId == orderId &&
        state.orderDetails.isNotEmpty) {
      return;
    }

    final load = ++_detailsLoad;
    state = state.copyWith(
      detailsStatus: NetworkState.loading,
      orderDetails: [],
      orderId: orderId,
      errorMessage: null,
      updateStatus: NetworkState.idle,
      updatingStatus: null,
      cashierStatus: NetworkState.idle,
    );

    final result = await ref.read(getOrderDetailsUseCaseProvider)(orderId);
    if (load != _detailsLoad) return;

    result.fold(
      (failure) {
        state = state.copyWith(
          detailsStatus: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (data) {
        state = state.copyWith(
          detailsStatus: NetworkState.success,
          orderDetails: data.todayOrder ?? [],
        );
      },
    );
  }

  /// Returns `true` on success so the screen can pop.
  Future<bool> updateOrderStatus(int orderId, int status) async {
    if (state.updateStatus == NetworkState.loading) return false;

    state = state.copyWith(
      updateStatus: NetworkState.loading,
      updatingStatus: status,
      updateErrorMessage: null,
    );

    final current = await ref.read(getOrderDetailsUseCaseProvider)(orderId);
    if (_disposed) return false;
    final checkFailure = current.fold((failure) => failure, (_) => null);
    if (checkFailure != null) {
      state = state.copyWith(
        updateStatus: NetworkState.error,
        updatingStatus: null,
        updateErrorMessage: checkFailure.message,
      );
      return false;
    }
    final rows = current.fold((_) => null, (data) => data.todayOrder) ?? [];
    final currentStatus = rows.firstOrNull?.status;
    if (!OrderUtils.canRespond(currentStatus)) {
      ++_detailsLoad;
      if (state.orderId == orderId && rows.isNotEmpty) {
        state = state.copyWith(
          orderDetails: rows,
          detailsStatus: NetworkState.success,
        );
      }
      if (currentStatus != null) _applyStatus(orderId, currentStatus);
      state = state.copyWith(
        updateStatus: NetworkState.idle,
        updatingStatus: null,
      );
      return false;
    }

    final result = await ref.read(updateOrderStatusUseCaseProvider)(
      orderId,
      status,
    );

    return result.fold(
      (failure) {
        state = state.copyWith(
          updateStatus: NetworkState.error,
          updatingStatus: null,
          updateErrorMessage: failure.message,
        );
        return false;
      },
      (_) {
        _applyStatus(orderId, status);
        state = state.copyWith(
          updateStatus: NetworkState.success,
          updatingStatus: status,
        );
        return true;
      },
    );
  }

  Future<bool> updateOrderCheckCashierCode(
    int orderId,
    String cashierCode,
    int status,
  ) async {
    if (state.cashierStatus == NetworkState.loading) return false;

    state = state.copyWith(cashierStatus: NetworkState.loading);

    final result = await ref.read(updateOrderCheckCashierUseCaseProvider)(
      orderId,
      cashierCode,
      status,
    );

    return result.fold(
      (failure) {
        state = state.copyWith(
          cashierStatus: NetworkState.error,
          updateErrorMessage: failure.message,
        );
        return false;
      },
      (data) {
        _applyStatus(orderId, status);
        state = state.copyWith(
          cashierStatus: NetworkState.success,
          successMessage: data.message,
        );
        return true;
      },
    );
  }

  /// The backend has confirmed this status. The screen opened next reads the
  /// booking again; this keeps the state right until that answer arrives.
  void _applyStatus(int orderId, int status) {
    state = state.copyWith(
      orders: [
        for (final order in state.orders)
          order.number == orderId ? order.copyWith(status: status) : order,
      ],
      orderDetails: [
        for (final row in state.orderDetails)
          row?.number == orderId ? row?.copyWith(status: status) : row,
      ],
    );
  }

  void selectOrderId(int orderId) {
    state = state.copyWith(orderId: orderId);
  }

  void resetUpdateStatus() {
    state = state.copyWith(
      updateStatus: NetworkState.idle,
      updatingStatus: null,
    );
  }
}