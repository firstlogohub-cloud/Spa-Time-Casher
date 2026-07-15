// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddTicketResponseModelImpl _$$AddTicketResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddTicketResponseModelImpl(
      message: json['message'] == null
          ? null
          : MessageData.fromJson(json['message'] as Map<String, dynamic>),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$AddTicketResponseModelImplToJson(
        _$AddTicketResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'code': instance.code,
    };

_$MessageDataImpl _$$MessageDataImplFromJson(Map<String, dynamic> json) =>
    _$MessageDataImpl(
      newTicket: json['new_ticket'] == null
          ? null
          : NewTicketData.fromJson(json['new_ticket'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MessageDataImplToJson(_$MessageDataImpl instance) =>
    <String, dynamic>{
      'new_ticket': instance.newTicket,
    };

_$NewTicketDataImpl _$$NewTicketDataImplFromJson(Map<String, dynamic> json) =>
    _$NewTicketDataImpl(
      id: (json['id'] as num?)?.toInt(),
      userId: json['user_id'] as String?,
      ticketTitle: json['ticket_title'] as String?,
      status: (json['status'] as num?)?.toInt(),
      customerServiceId: (json['customer_service_id'] as num?)?.toInt(),
      ticketDate: json['ticket_date'] as String?,
      orderId: json['order_id'] as String?,
      appSource: json['app_source'] as String?,
      reasonId: (json['reason_id'] as num?)?.toInt(),
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      statusText: json['status_text'] as String?,
    );

Map<String, dynamic> _$$NewTicketDataImplToJson(_$NewTicketDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'ticket_title': instance.ticketTitle,
      'status': instance.status,
      'customer_service_id': instance.customerServiceId,
      'ticket_date': instance.ticketDate,
      'order_id': instance.orderId,
      'app_source': instance.appSource,
      'reason_id': instance.reasonId,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'status_text': instance.statusText,
    };
