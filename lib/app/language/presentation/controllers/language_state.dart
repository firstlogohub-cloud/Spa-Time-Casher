part of 'language_controller.dart';

@freezed
abstract class LanguageState with _$LanguageState {
  const LanguageState._();

  const factory LanguageState({
    // @Default(NetworkState.idle) NetworkState status,
    // LoginResponseModel? user,
    String? languageCode,
    String? errorMessage,
  }) = _LanguageState;

  // bool get isLoading => status == NetworkState.loading;
  // bool get isSuccess => status == NetworkState.success;
  // bool get hasError => status == NetworkState.error && errorMessage != null;
}
