part of 'bookings_controller.dart';

@freezed
class BookingsState with _$BookingsState {
  const BookingsState._();

  const factory BookingsState({
    // Orders List
    @Default(NetworkState.idle)
    NetworkState ordersStatus,

    // Details
    @Default(NetworkState.idle)
    NetworkState detailsStatus,

    // Update Status
    @Default(NetworkState.idle)
    NetworkState updateStatus,

    // Cashier Check
    @Default(NetworkState.idle)
    NetworkState cashierStatus,

    @Default([])
    List<OrderModel> orders,

    @Default([])
    List<TodayOrder?> orderDetails,
    int? orderId,
    String? errorMessage,
    String? successMessage,
    String? updateErrorMessage,

    int? updatingStatus,
  }) = _BookingsState;

  bool get isOrdersLoading =>
      ordersStatus == NetworkState.loading;

  bool get isDetailsLoading =>
      detailsStatus == NetworkState.loading;

  bool get isUpdating =>
      updateStatus == NetworkState.loading;

  bool get isCashierLoading =>
      cashierStatus == NetworkState.loading;
}