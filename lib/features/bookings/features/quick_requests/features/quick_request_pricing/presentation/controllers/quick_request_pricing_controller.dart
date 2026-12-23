import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../../../core/constants/enums.dart';
import '../../../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../../../core/network/error/failure.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../../../data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import '../../../../data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../../../../presentation/controllers/quick_requests_controller.dart';
import '../../../../presentation/providers/quick_requests_providers.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';
import '../../../../presentation/utils/request_time_limit.dart';
import '../../../quick_request_details/presentation/controllers/quick_request_details_controller.dart';

part 'quick_request_pricing_state.dart';
part 'quick_request_pricing_controller.freezed.dart';
part 'quick_request_pricing_controller.g.dart';

@riverpod
class QuickRequestPricingController extends _$QuickRequestPricingController {
  bool _isDisposed = false;

  @override
  QuickRequestPricingState build(int requestId) {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
    });
    Future.microtask(() {
      if (!_isDisposed) loadSpecialists();
    });
    return const QuickRequestPricingState();
  }

  int? get _cashierId => ref.read(hiveServiceProvider).readCashierIdAsInt();

  Future<void> loadSpecialists() async {
    if (_isDisposed) return;
    state = state.copyWith(
      specialistsStatus: NetworkState.loading,
      errorMessage: null,
      selectedSpecialistId: null,
      selectedSlot: null,
    );

    final cashierId = _cashierId;
    if (cashierId == null) {
      if (_isDisposed) return;
      state = state.copyWith(
        specialistsStatus: NetworkState.error,
        errorMessage: L10n.cashierSessionMissing,
      );
      return;
    }

    final result = await ref.read(getQuickRequestSpecialistsUseCaseProvider)(
        requestId, cashierId);

    if (_isDisposed) return;
    result.fold(
      (failure) {
        if (_isDisposed) return;
        state = state.copyWith(
          specialistsStatus: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (response) {
        if (_isDisposed) return;
        final specialists = response.data?.specialists
                ?.whereType<QuickSpecialistModel>()
                .toList() ??
            [];
        state = state.copyWith(
          specialistsStatus: NetworkState.success,
          specialists: specialists,
        );
      },
    );
  }

  void onPriceChanged(String value) {
    state = state.copyWith(price: value);
  }

  void toggleSpecialist(int specialistId) {
    final isOpen = state.selectedSpecialistId == specialistId;
    state = state.copyWith(
      selectedSpecialistId: isOpen ? null : specialistId,
      selectedSlot: null,
    );
  }

  void selectSlot(int specialistId, String slot) {
    if (_findSlot(specialistId, slot) == null) return;
    state = state.copyWith(selectedSpecialistId: specialistId, selectedSlot: slot);
  }

  String? _findSlot(int specialistId, String slot) {
    for (final specialist in state.specialists) {
      if (specialist.id != specialistId) continue;
      final slots = specialist.slots ?? const <String>[];
      return slots.contains(slot) ? slot : null;
    }
    return null;
  }

  QuickRequestModel? get _latestRequest {
    final provider = quickRequestDetailsControllerProvider(requestId);
    if (!ref.exists(provider)) return null;
    return ref.read(provider).request;
  }

  Future<String?> sendOffer() async {
    if (state.isSending || state.isSent) return null;
    final price = state.parsedPrice;
    final employeeId = state.selectedSpecialistId;
    final startsAt = state.selectedSlot;
    final cashierId = _cashierId;
    if (price == null || employeeId == null || startsAt == null) return null;
    if (cashierId == null) {
      state = state.copyWith(
        sendStatus: NetworkState.error,
        sendError: L10n.cashierSessionMissing,
      );
      return null;
    }

    if (_findSlot(employeeId, startsAt) == null) {
      state = state.copyWith(
        sendStatus: NetworkState.error,
        sendError: LocaleKeys.quick_choose_slot.tr(),
        selectedSlot: null,
      );
      return null;
    }

    final latest = _latestRequest;
    if (latest != null && !QuickRequestFormatter.canPrice(latest)) {
      state = state.copyWith(
        sendStatus: NetworkState.error,
        sendError: LocaleKeys.quick_pricing_closed.tr(),
      );
      return null;
    }

    state = state.copyWith(sendStatus: NetworkState.loading, sendError: null);

    final result = await ref.read(sendQuickOfferUseCaseProvider)(
      requestId: requestId,
      cashierId: cashierId,
      price: price,
      employeeId: employeeId,
      startsAt: startsAt,
    );
    if (_isDisposed) return null;

    final failure = result.fold<Failure?>((f) => f, (_) => null);
    if (failure == null) {
      final response = result.getOrElse(() => const QuickSendOfferResponseModel());
      _markSent();
      return response.message ?? '';
    }

    if (failure.errorCode == pricingWindowClosedCode) {
      state = state.copyWith(
        sendStatus: NetworkState.error,
        sendError: LocaleKeys.quick_pricing_closed.tr(),
      );
      _refreshRequest();
      return null;
    }

    if (_isUncertain(failure)) {
      final stored = await _storedOfferFor(cashierId, employeeId);
      if (_isDisposed) return null;
      if (stored) {
        _markSent();
        return '';
      }
    }

    state = state.copyWith(
      sendStatus: NetworkState.error,
      sendError: failure.message,
    );
    _refreshRequest();
    return null;
  }

  static const pricingWindowClosedCode = 'pricing_window_closed';

  static bool _isUncertain(Failure failure) =>
      failure is NetworkFailure || failure.statusCode == 408;

  Future<bool> _storedOfferFor(int cashierId, int employeeId) async {
    final details = await withinQuickRequestTimeLimit(
      ref.read(getQuickRequestDetailsUseCaseProvider)(requestId, cashierId),
    );
    return details.fold(
      (_) => false,
      (response) {
        final offer = response.data?.myOffer;
        return offer != null &&
            offer.specialist?.id == employeeId &&
            QuickRequestFormatter.isOfferSent(response.data!);
      },
    );
  }

  void _markSent() {
    state = state.copyWith(sendStatus: NetworkState.success);
    _refreshRequest();
  }

  void _refreshRequest() {
    final details = quickRequestDetailsControllerProvider(requestId);
    if (ref.exists(details)) ref.read(details.notifier).loadDetails();
    ref
        .read(quickRequestsControllerProvider.notifier)
        .loadRequests(forceRefresh: true);
  }
}