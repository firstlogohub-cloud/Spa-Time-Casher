part of 'splash_controller.dart';

@freezed
abstract class SplashState with _$SplashState {
  const SplashState._();

  const factory SplashState({
    @Default(NetworkState.idle) NetworkState status,
    SplashDestination? destination,
  }) = _SplashState;

  bool get isInitializing => status == NetworkState.loading;
  bool get isCompleted => status == NetworkState.success && destination != null;
}
