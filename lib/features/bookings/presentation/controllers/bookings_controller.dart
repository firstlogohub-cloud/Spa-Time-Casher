
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers/core_providers.dart';
import '../../../../core/constants/enums.dart';

import '../../../home/presentation/providers/home_providers.dart';
import '../../data/models/book_details_response_model/booking_details_response_model.dart';
import '../../data/models/today_order_response_model/today_bookings_response_model.dart';
import '../providers/bookings_providers.dart';

part 'bookings_state.dart';
part 'bookings_controller.freezed.dart';
part 'bookings_controller.g.dart';

@riverpod
class BookingsController extends _$BookingsController {
  @override
  BookingsState build() {
    Future.microtask(loadTodayOrders);
    return const BookingsState();
  }

  Future<void> loadTodayOrders() async {
    state = state.copyWith(
      ordersStatus: NetworkState.loading,
      errorMessage: null,
    );

    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();

    if (centerId == null) {
      state = state.copyWith(
        ordersStatus: NetworkState.error,
        errorMessage: 'Center ID not found',
      );
      return;
    }

    final result = await ref.read(getTodayOrdersUseCaseProvider)(centerId);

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

  Future<void> loadOrderDetails(int orderId) async {
    state = state.copyWith(
      detailsStatus: NetworkState.loading,
      orderDetails: [],
      errorMessage: null,
      updateStatus: NetworkState.idle,
      updatingStatus: null,
    );

    final result = await ref.read(getOrderDetailsUseCaseProvider)(orderId);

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
    state = state.copyWith(
      updateStatus: NetworkState.loading,
      updatingStatus: status,
      updateErrorMessage: null,
    );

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
        state = state.copyWith(
          cashierStatus: NetworkState.success,
          successMessage: data.message,
        );
        return true;
      },
    );
  }
  selectOrderId(int orderId) {
    state=state.copyWith(orderId: orderId);
  }

  void resetUpdateStatus() {
    state = state.copyWith(
      updateStatus: NetworkState.idle,
      updatingStatus: null,
    );
  }
}