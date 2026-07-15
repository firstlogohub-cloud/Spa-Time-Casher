// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'previous_bookings_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PreviousBookingsResponseModelImpl
    _$$PreviousBookingsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$PreviousBookingsResponseModelImpl(
          order: (json['order'] as List<dynamic>?)
              ?.map((e) => e == null
                  ? null
                  : PreviousBookingsOrder.fromJson(e as Map<String, dynamic>))
              .toList(),
          code: (json['code'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$PreviousBookingsResponseModelImplToJson(
        _$PreviousBookingsResponseModelImpl instance) =>
    <String, dynamic>{
      'order': instance.order,
      'code': instance.code,
    };

_$PreviousBookingsOrderImpl _$$PreviousBookingsOrderImplFromJson(
        Map<String, dynamic> json) =>
    _$PreviousBookingsOrderImpl(
      number: (json['number'] as num?)?.toInt(),
      orderType: json['order_type'] as String?,
      status: (json['status'] as num?)?.toInt(),
      date: json['date'] as String?,
      client: json['client'] as String?,
    );

Map<String, dynamic> _$$PreviousBookingsOrderImplToJson(
        _$PreviousBookingsOrderImpl instance) =>
    <String, dynamic>{
      'number': instance.number,
      'order_type': instance.orderType,
      'status': instance.status,
      'date': instance.date,
      'client': instance.client,
    };
