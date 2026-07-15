part of 'previous_bookings_controller.dart';

@freezed
abstract class PreviousBookingsState with _$PreviousBookingsState {
  const PreviousBookingsState._();

  const factory PreviousBookingsState({
    @Default(NetworkState.idle) NetworkState previousOrdersStatus,
    @Default([])   List<PreviousBookingsOrder?> previousOrders,
    String? errorMessage,
  }) = _PreviousBookingsState;


  bool get isPreviousOrdersLoading =>
      previousOrdersStatus == NetworkState.loading;

  // bool get isDetailsLoading =>
  //     detailsStatus == NetworkState.loading;
  //
  // bool get isUpdating =>
  //     updateStatus == NetworkState.loading;
  //
  // bool get isCashierLoading =>
  //     cashierStatus == NetworkState.loading;
}
