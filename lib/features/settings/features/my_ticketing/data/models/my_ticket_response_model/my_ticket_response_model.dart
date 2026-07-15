// To parse this JSON data, do
//
//     final myTicketResponseModel = myTicketResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_ticket_response_model.freezed.dart';
part 'my_ticket_response_model.g.dart';


@freezed
class MyTicketResponseModel with _$MyTicketResponseModel {
  const factory MyTicketResponseModel({
    @JsonKey(name: "ticket")
    List<TicketData?>? ticket,
    @JsonKey(name: "code")
    int ?code,
  }) = _MyTicketResponseModel;

  factory MyTicketResponseModel.fromJson(Map<String, dynamic> json) => _$MyTicketResponseModelFromJson(json);
}

@freezed
class TicketData with _$TicketData {
  const factory TicketData({
    @JsonKey(name: "id")
    int ?id,
    @JsonKey(name: "user_id")
    int ?userId,
    @JsonKey(name: "customer_service_id")
    int ?customerServiceId,
    @JsonKey(name: "order_id")
    int? orderId,
    @JsonKey(name: "ticket_title")
    String? ticketTitle,
    @JsonKey(name: "ticket_date")
    String ?ticketDate,
    @JsonKey(name: "status")
    int ?status,
    @JsonKey(name: "app_source")
    String? appSource,
    @JsonKey(name: "reason_id")
    int ?reasonId,
    @JsonKey(name: "comment")
      String? comment,
    @JsonKey(name: "created_at")
    String? createdAt,
    @JsonKey(name: "updated_at")
    String ?updatedAt,
    @JsonKey(name: "status_text")
    String? statusText,
  }) = _TicketData;

  factory TicketData.fromJson(Map<String, dynamic> json) => _$TicketDataFromJson(json);
}
