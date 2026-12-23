import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';

import '../../../../core/di/providers/core_providers.dart';
import '../../../../core/constants/enums.dart';
import '../providers/home_providers.dart';

part 'home_state.dart';
part 'home_controller.freezed.dart';
part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    Future.microtask(() async {
      await loadHomeData();
      checkOnlineOfflineCenter();
    });
    return const HomeState();
  }

  Future<void> loadHomeData() async {
    state = state.copyWith(status: NetworkState.loading, errorMessage: null);

    final centerId = _resolveCenterId();
    if (centerId == null) {
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }

    final result = await ref.read(getHomeDataUseCaseProvider)(centerId);

    result.fold(
      (failure) => state = state.copyWith(
        status: NetworkState.error,
        errorMessage: failure.message,
      ),
      (data) {
        state = state.copyWith(
          status: NetworkState.success,
          homeData: data,
        );
      },
    );
  }

  int? _resolveCenterId() {
    return ref.read(hiveServiceProvider).readCenterIdAsInt();
  }

  void onSearchChanged(String query) {
    // TODO: implement search filtering when ready
  }

  void checkOnlineOfflineCenter() {
    final centerStatusCode = ref.read(hiveServiceProvider).readCenterStatus();
    if (centerStatusCode == null || centerStatusCode == '800') {
      state = state.copyWith(centerStatus: false);
    } else if (centerStatusCode == '801') {
      state = state.copyWith(centerStatus: true);
    }
  }

  Future<bool> toggleOnlineOfflineCenter() async {
    final centerStatusCode = ref.read(hiveServiceProvider).readCenterStatus();
    if (centerStatusCode == null || centerStatusCode == '800') {
      state = state.copyWith(
        centerStatus: true,
        status: NetworkState.loading,
      );
      return await _toggleCenterOnline();
    } else if (centerStatusCode == '801') {
      state = state.copyWith(
        centerStatus: false,
        status: NetworkState.loading,
      );
      return await _toggleCenterOffline();
    }
    return false;
  }

  Future<bool> _toggleCenterOffline() async {
    final centerId = _resolveCenterId();
    final result = await ref.read(setOfflineCenterUseCaseProvider)(centerId!);

    return result.fold(
      (failure) {
        state = state.copyWith(
          status: NetworkState.error,
          centerStatus: true, // Rollback to online on failure
          errorMessage: failure.message,
        );
        return false;
      },
      (data) {
        state = state.copyWith(
          status: NetworkState.success,
          centerStatus: false,
        );
        return true;
      },
    );
  }

  Future<bool> _toggleCenterOnline() async {
    final centerId = _resolveCenterId();
    final result = await ref.read(setOnlineCenterUseCaseProvider)(centerId!);

    return result.fold(
      (failure) {
        state = state.copyWith(
          status: NetworkState.error,
          centerStatus: false, // Rollback to offline on failure
          errorMessage: failure.message,
        );
        return false;
      },
      (data) {
        state = state.copyWith(
          status: NetworkState.success,
          centerStatus: true,
        );
        return true;
      },
    );
  }
}
