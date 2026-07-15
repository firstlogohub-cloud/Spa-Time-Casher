// To parse this JSON data, do
//
//     final cancelTicketReasonsResponseModel = cancelTicketReasonsResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spatime_cashier/core/models/localization_model.dart';

part 'cancel_ticket_reasons_response_model.freezed.dart';
part 'cancel_ticket_reasons_response_model.g.dart';


@freezed
class CancelTicketReasonsResponseModel with _$CancelTicketReasonsResponseModel {
  const factory CancelTicketReasonsResponseModel({
    @JsonKey(name: "Reasons")
    List<Reason?> ?reasons,
    @JsonKey(name: "code")
    int? code,
  }) = _CancelTicketReasonsResponseModel;

  factory CancelTicketReasonsResponseModel.fromJson(Map<String, dynamic> json) => _$CancelTicketReasonsResponseModelFromJson(json);
}

@freezed
class Reason with _$Reason {
  const factory Reason({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "message")
    LocalizationModel? message,
    @JsonKey(name: "type")
    String ?type,
    @JsonKey(name: "created_at")
    String? createdAt,
    @JsonKey(name: "updated_at")
    String? updatedAt,
  }) = _Reason;

  factory Reason.fromJson(Map<String, dynamic> json) => _$ReasonFromJson(json);
}


