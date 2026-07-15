import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/enums.dart';
import '../../data/model/login_response_model.dart';
import '../providers/auth_providers.dart';

part 'login_state.dart';
part 'login_controller.freezed.dart';
part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() => const LoginState();

  Future<void> login({
    required String username,
    required String password,
  }) async {
    if (state.isLoading) return;

    state = state.copyWith(
      status: NetworkState.loading,
      errorMessage: null,
    );

    final result = await ref.read(loginUseCaseProvider)(
      username: username.trim(),
      password: password,
    );

    result.fold(
      (failure) => state = state.copyWith(
        status: NetworkState.error,
        errorMessage: failure.message,
      ),
      (user) => state = state.copyWith(
        status: NetworkState.success,
        user: user,
        errorMessage: null,
      ),
    );
  }

  void clearError() {
    if (state.errorMessage == null) return;
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const LoginState();
  }
}
