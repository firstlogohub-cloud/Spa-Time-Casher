import 'package:spatime_cashier/core/localization/l10n.dart';
import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';

import '../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../home/presentation/providers/home_providers.dart';
import '../../data/models/previous_bookings_response_model/previous_bookings_response_model.dart';
import '../providers/previous_bookings_providers.dart';

part 'previous_bookings_state.dart';
part 'previous_bookings_controller.freezed.dart';
part 'previous_bookings_controller.g.dart';

@riverpod
class PreviousBookingsController extends _$PreviousBookingsController {
  @override
  PreviousBookingsState build() {
    Future.microtask(previousBookings);

    return const PreviousBookingsState();
  }

  Future<void> previousBookings() async {
    state = state.copyWith(
      previousOrdersStatus: NetworkState.loading,
    );
    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();

    if (centerId == null) {
      state = state.copyWith(
        previousOrdersStatus: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }

    final result = await ref.read(getPreviousBookingsUseCaseProvider)(centerId);

    result.fold(
      (failure) => state = state.copyWith(
        previousOrdersStatus: NetworkState.error,
        errorMessage: failure.message,
      ),
      (data) {
        state = state.copyWith(
          previousOrdersStatus: NetworkState.success,
          previousOrders: data.order ?? [],


        );
      },
    );
  }
  //
  // Future<int?> _resolveCenterId() async {
  //   final stored = await ref.read(secureStorageServiceProvider).readCenterId();
  //   if (stored == null || stored.trim().isEmpty) return null;
  //   return int.tryParse(stored.trim());
  // }
  //
  // String get _languageCode => PlatformDispatcher.instance.locale.languageCode;
  //
  // void onSearchChanged(String query) {
  //   // TODO: implement search filtering when ready
  // }
  //
  // Future<void> checkOnlineOfflineCenter() async {
  //   final centerStatusCode =
  //       await ref.read(secureStorageServiceProvider).readCenterStatus();
  //   if (centerStatusCode == null || centerStatusCode == '800') {
  //     state = state.copyWith(centerStatus: false);
  //   } else if (centerStatusCode == '801') {
  //     state = state.copyWith(centerStatus: true);
  //   }
  // }
  //
  // Future<void> toggleOnlineOfflineCenter() async {
  //   final centerStatusCode =
  //       await ref.read(secureStorageServiceProvider).readCenterStatus();
  //   if (centerStatusCode == null || centerStatusCode == '800') {
  //     state = state.copyWith(centerStatus: true);
  //     _toggleCenterOnline();
  //   } else if (centerStatusCode == '801') {
  //     state = state.copyWith(centerStatus: false);
  //     _toggleCenterOffline();
  //   }
  // }
  //
  // Future<void> _toggleCenterOffline() async {
  //   final centerId = await _resolveCenterId();
  //   final result = await ref.read(setOfflineCenterUseCaseProvider)(centerId!);
  //
  //   result.fold(
  //     (failure) => state = state.copyWith(
  //       status: NetworkState.error,
  //       centerStatus: true, // Rollback to online on failure
  //       errorMessage: failure.message,
  //     ),
  //     (data) {
  //       state = state.copyWith(
  //         status: NetworkState.success,
  //         centerStatus: false,
  //       );
  //     },
  //   );
  // }
  //
  // Future<void> _toggleCenterOnline() async {
  //   final centerId = await _resolveCenterId();
  //   final result = await ref.read(setOnlineCenterUseCaseProvider)(centerId!);
  //
  //   result.fold(
  //     (failure) => state = state.copyWith(
  //       status: NetworkState.error,
  //       centerStatus: false, // Rollback to offline on failure
  //       errorMessage: failure.message,
  //     ),
  //     (data) {
  //       state = state.copyWith(
  //         status: NetworkState.success,
  //         centerStatus: true,
  //       );
  //     },
  //   );
  // }
}
