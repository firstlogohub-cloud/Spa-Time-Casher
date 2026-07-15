part of 'help_support_controller.dart';

@freezed
abstract class HelpSupportState with _$HelpSupportState {
  const HelpSupportState._();

  const factory HelpSupportState({
    @Default(NetworkState.idle) NetworkState deleteAccountStatus,
    String? errorMessage,
    String? successMessage,
  }) = _HelpSupportState;
}
