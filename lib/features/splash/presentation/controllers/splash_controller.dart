import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../domain/entities/splash_destination.dart';
import '../constants/splash_constants.dart';
import '../providers/splash_providers.dart';

part 'splash_state.dart';
part 'splash_controller.freezed.dart';
part 'splash_controller.g.dart';

@riverpod
class SplashController extends _$SplashController {
  @override
  SplashState build() => const SplashState();

  Future<SplashDestination> initialize() async {
    if (state.isInitializing || state.isCompleted) {
      return state.destination ?? SplashDestination.login;
    }

    state = state.copyWith(status: NetworkState.loading);

    try {
      final results = await Future.wait<Object?>([
        Future<void>.delayed(SplashConstants.minDisplayDuration),
        ref.read(resolveSplashDestinationUseCaseProvider)(),
      ]);

      final destination = results[1]! as SplashDestination;

      state = state.copyWith(
        status: NetworkState.success,
        destination: destination,
      );

      return destination;
    } catch (_) {
      state = state.copyWith(
        status: NetworkState.error,
        destination: SplashDestination.login,
      );
      return SplashDestination.login;
    }
  }
}
