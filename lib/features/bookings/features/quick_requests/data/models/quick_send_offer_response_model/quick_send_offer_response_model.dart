import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_send_offer_response_model.freezed.dart';
part 'quick_send_offer_response_model.g.dart';

@freezed
class QuickSendOfferResponseModel with _$QuickSendOfferResponseModel {
  const factory QuickSendOfferResponseModel({
    String? message,
  }) = _QuickSendOfferResponseModel;

  factory QuickSendOfferResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickSendOfferResponseModelFromJson(json);
}
