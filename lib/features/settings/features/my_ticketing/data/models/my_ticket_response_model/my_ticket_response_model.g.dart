// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MyTicketResponseModelImpl _$$MyTicketResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MyTicketResponseModelImpl(
      ticket: (json['ticket'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : TicketData.fromJson(e as Map<String, dynamic>))
          .toList(),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$MyTicketResponseModelImplToJson(
        _$MyTicketResponseModelImpl instance) =>
    <String, dynamic>{
      'ticket': instance.ticket,
      'code': instance.code,
    };

_$TicketDataImpl _$$TicketDataImplFromJson(Map<String, dynamic> json) =>
    _$TicketDataImpl(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      customerServiceId: (json['customer_service_id'] as num?)?.toInt(),
      orderId: (json['order_id'] as num?)?.toInt(),
      ticketTitle: json['ticket_title'] as String?,
      ticketDate: json['ticket_date'] as String?,
      status: (json['status'] as num?)?.toInt(),
      appSource: json['app_source'] as String?,
      reasonId: (json['reason_id'] as num?)?.toInt(),
      comment: json['comment'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      statusText: json['status_text'] as String?,
    );

Map<String, dynamic> _$$TicketDataImplToJson(_$TicketDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'customer_service_id': instance.customerServiceId,
      'order_id': instance.orderId,
      'ticket_title': instance.ticketTitle,
      'ticket_date': instance.ticketDate,
      'status': instance.status,
      'app_source': instance.appSource,
      'reason_id': instance.reasonId,
      'comment': instance.comment,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'status_text': instance.statusText,
    };
