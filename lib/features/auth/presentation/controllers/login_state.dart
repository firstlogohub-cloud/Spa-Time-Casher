part of 'login_controller.dart';

@freezed
abstract class LoginState with _$LoginState {
  const LoginState._();

  const factory LoginState({
    @Default(NetworkState.idle) NetworkState status,
    LoginResponseModel? user,
    String? errorMessage,
  }) = _LoginState;

  bool get isLoading => status == NetworkState.loading;
  bool get isSuccess => status == NetworkState.success;
  bool get hasError => status == NetworkState.error && errorMessage != null;
}
