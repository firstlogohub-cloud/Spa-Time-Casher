part of 'my_ticketing_controller.dart';

// @freezed
// abstract class MyTicketingState with _$MyTicketingState {
//   const MyTicketingState._();
//
//   const factory MyTicketingState({
// @Default(NetworkState.idle) NetworkState status,
//     @Default([]) MyTicketResponseModel? myTicket,
//     String? errorMessage,
//   }) = _MyTicketingState;
//
//   //
//   // bool get isPreviousOrdersLoading =>
//   //     previousOrdersStatus == NetworkState.loading;
//
//   // bool get isDetailsLoading =>
//   //     detailsStatus == NetworkState.loading;
//   //
//   // bool get isUpdating =>
//   //     updateStatus == NetworkState.loading;
//   //
//   // bool get isCashierLoading =>
//   //     cashierStatus == NetworkState.loading;
// }
@freezed
abstract class MyTicketingState with _$MyTicketingState {
  const MyTicketingState._();

  const factory MyTicketingState({
    @Default(NetworkState.idle) NetworkState myTicketStatus,
    @Default(NetworkState.idle) NetworkState cancelTicketReasonsStatus,
    @Default(NetworkState.idle) NetworkState addCancelTicketReasonsStatus,
    @Default(NetworkState.idle) NetworkState ticketCommentsStatus,
    @Default(NetworkState.idle) NetworkState sendCommentStatus,
    @Default([]) List<MessageData?> comments,

    MyTicketResponseModel? myTicket,
    CancelTicketReasonsResponseModel ?cancelTicketReasons,
    String? errorMessage,
  }) = _MyTicketingState;

  // bool get isLoadingTicket => myTicketStatus == NetworkState.loading;
  // bool get isSuccessTicket => myTicketStatus == NetworkState.success;
  // bool get hasErrorTicket => myTicketStatus == NetworkState.error;
  // bool get isLoadingReasons => cancelTicketReasonsStatus == NetworkState.loading;
  // bool get isSuccessReasons => cancelTicketReasonsStatus == NetworkState.success;
  // bool get hasErrorReasons => cancelTicketReasonsStatus == NetworkState.error;

}