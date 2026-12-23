import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../home/presentation/providers/home_providers.dart';
import '../providers/help_support_providers.dart';

part 'help_support_state.dart';
part 'help_support_controller.freezed.dart';
part 'help_support_controller.g.dart';

@riverpod
class HelpSupportController extends _$HelpSupportController {
  @override
  HelpSupportState build() {
    return const HelpSupportState();
  }

  Future<void> deleteAccount() async {
    state = state.copyWith(
      deleteAccountStatus: NetworkState.loading,
      errorMessage: null,
      successMessage: null,
    );
    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();

    if (cashierId == null) {
      state = state.copyWith(
        deleteAccountStatus: NetworkState.error,
        errorMessage: LocaleKeys.error_cashier_session_missing.tr(),
      );
      return;
    }

    final response = await ref.read(deleteAccountUseCaseProvider)(cashierId);

    await response.fold(
      (failure) async {
        state = state.copyWith(
          deleteAccountStatus: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (data) async {
        await ref.read(authSessionNotifierProvider).clearAllLocalData();
        state = state.copyWith(
          deleteAccountStatus: NetworkState.success,
          successMessage: localizedApiMessage(data.message) ??
              LocaleKeys.account_deleted_success.tr(),
        );
      },
    );
  }
}
