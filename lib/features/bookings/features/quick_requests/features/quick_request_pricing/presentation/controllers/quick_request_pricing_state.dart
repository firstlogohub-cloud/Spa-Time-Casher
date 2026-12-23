part of 'quick_request_pricing_controller.dart';

@freezed
class QuickRequestPricingState with _$QuickRequestPricingState {
  const QuickRequestPricingState._();

  const factory QuickRequestPricingState({
    @Default(NetworkState.idle) NetworkState specialistsStatus,
    @Default([]) List<QuickSpecialistModel> specialists,
    String? errorMessage,
    @Default('') String price,
    int? selectedSpecialistId,

    String? selectedSlot,

    @Default(NetworkState.idle) NetworkState sendStatus,
    String? sendError,
  }) = _QuickRequestPricingState;

  bool get isSending => sendStatus == NetworkState.loading;

  bool get isSent => sendStatus == NetworkState.success;

  bool get isReadyToSend =>
      parsedPrice != null && selectedSpecialistId != null && selectedSlot != null;

  num? get parsedPrice {
    final value = num.tryParse(price);
    return value != null && value > 0 ? value : null;
  }
}