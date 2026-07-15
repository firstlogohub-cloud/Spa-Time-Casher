// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookingDetailsResponseModelImpl _$$BookingDetailsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BookingDetailsResponseModelImpl(
      todayOrder: (json['today_order'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : TodayOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$BookingDetailsResponseModelImplToJson(
        _$BookingDetailsResponseModelImpl instance) =>
    <String, dynamic>{
      'today_order': instance.todayOrder,
      'code': instance.code,
    };

_$TodayOrderImpl _$$TodayOrderImplFromJson(Map<String, dynamic> json) =>
    _$TodayOrderImpl(
      number: (json['number'] as num?)?.toInt(),
      orderType: json['order_type'] as String?,
      status: (json['status'] as num?)?.toInt(),
      date: json['date'] as String?,
      client: json['client'] as String?,
      mobileNo: json['mobile_no'] as String?,
      lng: json['lng'] as String?,
      lat: json['lat'] as String?,
      paymentMethod: json['payment_method'] as String?,
      total: json['total'] as String?,
      ticketId: (json['ticket_id'] as num?)?.toInt(),
      reason: json['reason'] == null
          ? null
          : LocalizationModel.fromJson(json['reason'] as Map<String, dynamic>),
      packages: json['packages'] as String?,
      services: json['services'] == null
          ? null
          : BookDetailsServices.fromJson(
              json['services'] as Map<String, dynamic>),
      employees: json['employees'] == null
          ? null
          : BookDetailsEmployees.fromJson(
              json['employees'] as Map<String, dynamic>),
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
    );

Map<String, dynamic> _$$TodayOrderImplToJson(_$TodayOrderImpl instance) =>
    <String, dynamic>{
      'number': instance.number,
      'order_type': instance.orderType,
      'status': instance.status,
      'date': instance.date,
      'client': instance.client,
      'mobile_no': instance.mobileNo,
      'lng': instance.lng,
      'lat': instance.lat,
      'payment_method': instance.paymentMethod,
      'total': instance.total,
      'ticket_id': instance.ticketId,
      'reason': instance.reason,
      'packages': instance.packages,
      'services': instance.services,
      'employees': instance.employees,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

_$BookDetailsEmployeesImpl _$$BookDetailsEmployeesImplFromJson(
        Map<String, dynamic> json) =>
    _$BookDetailsEmployeesImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
      photo: json['photo'] as String?,
      photoUrl: json['photo_url'] as String?,
    );

Map<String, dynamic> _$$BookDetailsEmployeesImplToJson(
        _$BookDetailsEmployeesImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo': instance.photo,
      'photo_url': instance.photoUrl,
    };

_$BookDetailsServicesImpl _$$BookDetailsServicesImplFromJson(
        Map<String, dynamic> json) =>
    _$BookDetailsServicesImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$BookDetailsServicesImplToJson(
        _$BookDetailsServicesImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
