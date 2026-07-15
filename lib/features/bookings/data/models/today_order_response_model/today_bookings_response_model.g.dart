// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_bookings_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TodayBookingsResponseModelImpl _$$TodayBookingsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TodayBookingsResponseModelImpl(
      order: (json['order'] as List<dynamic>?)
          ?.map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TodayBookingsResponseModelImplToJson(
        _$TodayBookingsResponseModelImpl instance) =>
    <String, dynamic>{
      'order': instance.order,
      'code': instance.code,
    };

_$OrderModelImpl _$$OrderModelImplFromJson(Map<String, dynamic> json) =>
    _$OrderModelImpl(
      number: (json['number'] as num?)?.toInt(),
      orderType: json['order_type'] as String?,
      status: (json['status'] as num?)?.toInt(),
      date: json['date'] as String?,
      client: json['client'] as String?,
    );

Map<String, dynamic> _$$OrderModelImplToJson(_$OrderModelImpl instance) =>
    <String, dynamic>{
      'number': instance.number,
      'order_type': instance.orderType,
      'status': instance.status,
      'date': instance.date,
      'client': instance.client,
    };
