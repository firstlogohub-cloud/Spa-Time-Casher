part of 'quick_requests_controller.dart';

@freezed
class QuickRequestsState with _$QuickRequestsState {
  const QuickRequestsState._();

  const factory QuickRequestsState({
    @Default(NetworkState.idle) NetworkState status,
    @Default([]) List<QuickRequestModel> requests,
    String? errorMessage,

    int? acceptingRequestId,
    int? rejectingRequestId,
    int? withdrawingRequestId,
    int? ignoringRequestId,

    String? actionError,
  }) = _QuickRequestsState;

  bool get isLoading => status == NetworkState.loading;

  bool get isActionRunning =>
      acceptingRequestId != null ||
      rejectingRequestId != null ||
      withdrawingRequestId != null ||
      ignoringRequestId != null;
}