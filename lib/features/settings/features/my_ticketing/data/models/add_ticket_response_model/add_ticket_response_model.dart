// To parse this JSON data, do
//
//     final myTicketResponseModel = myTicketResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_ticket_response_model.freezed.dart';
part 'add_ticket_response_model.g.dart';


@freezed
class AddTicketResponseModel with _$AddTicketResponseModel {
  const factory AddTicketResponseModel({
    @JsonKey(name: "message")
   MessageData? message,
    @JsonKey(name: "code")
    int ?code,
  }) = _AddTicketResponseModel;

  factory AddTicketResponseModel.fromJson(Map<String, dynamic> json) => _$AddTicketResponseModelFromJson(json);
}

@freezed
class MessageData with _$MessageData {
  const factory MessageData({
    @JsonKey(name: "new_ticket")
    NewTicketData ?newTicket,
  }) = _MessageData;

  factory MessageData.fromJson(Map<String, dynamic> json) => _$MessageDataFromJson(json);
}
@freezed
class NewTicketData with _$NewTicketData {
  const factory NewTicketData({
    @JsonKey(name: "id")
    required int ?id,
    @JsonKey(name: "user_id")
    required String? userId,
    @JsonKey(name: "ticket_title")
    required String ?ticketTitle,
    @JsonKey(name: "status")
    required int? status,
    @JsonKey(name: "customer_service_id")
    required int ?customerServiceId,
    @JsonKey(name: "ticket_date")
    required String ?ticketDate,

    @JsonKey(name: "order_id")
    required String? orderId,
    @JsonKey(name: "app_source")
    required String ?appSource,
    @JsonKey(name: "reason_id")
    required int? reasonId,
    @JsonKey(name: "updated_at")
    required String? updatedAt,
    @JsonKey(name: "created_at")
    required String ?createdAt,
@JsonKey(name: "status_text")
    required String? statusText,

  }) = _NewTicketData;

  factory NewTicketData.fromJson(Map<String, dynamic> json) => _$NewTicketDataFromJson(json);
}
