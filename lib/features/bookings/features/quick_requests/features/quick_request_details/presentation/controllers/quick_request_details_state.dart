part of 'quick_request_details_controller.dart';

@freezed
class QuickRequestDetailsState with _$QuickRequestDetailsState {
  const QuickRequestDetailsState._();

  const factory QuickRequestDetailsState({
    @Default(NetworkState.idle) NetworkState status,

    QuickRequestModel? request,
    String? errorMessage,
  }) = _QuickRequestDetailsState;

  bool get isLoading => status == NetworkState.loading;
}