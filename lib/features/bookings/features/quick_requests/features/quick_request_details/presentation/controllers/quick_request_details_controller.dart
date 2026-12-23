import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../../../core/constants/enums.dart';
import '../../../../../../../../core/di/providers/core_providers.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../../../presentation/providers/quick_requests_providers.dart';

part 'quick_request_details_state.dart';
part 'quick_request_details_controller.freezed.dart';
part 'quick_request_details_controller.g.dart';

@riverpod
class QuickRequestDetailsController extends _$QuickRequestDetailsController {
  bool _isDisposed = false;

  @override
  QuickRequestDetailsState build(int requestId) {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
    });
    Future.microtask(() {
      if (!_isDisposed) loadDetails();
    });
    return const QuickRequestDetailsState();
  }

  Future<void> loadDetails() async {
    if (_isDisposed) return;
    state = state.copyWith(status: NetworkState.loading, errorMessage: null);

    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) {
      if (_isDisposed) return;
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: L10n.cashierSessionMissing,
      );
      return;
    }

    final result =
        await ref.read(getQuickRequestDetailsUseCaseProvider)(requestId, cashierId);

    if (_isDisposed) return;
    result.fold(
      (failure) {
        if (_isDisposed) return;
        state = state.copyWith(
          status: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (response) {
        if (_isDisposed) return;
        state = state.copyWith(
          status: NetworkState.success,
          request: response.data,
        );
      },
    );
  }
}