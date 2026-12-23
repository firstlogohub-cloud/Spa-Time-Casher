// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_accept_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickAcceptResponseModelImpl _$$QuickAcceptResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickAcceptResponseModelImpl(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : QuickAcceptDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuickAcceptResponseModelImplToJson(
        _$QuickAcceptResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$QuickAcceptDataModelImpl _$$QuickAcceptDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickAcceptDataModelImpl(
      request: tryParseQuickRequest(json['request']),
      orderId: parseFlexibleInt(json['order_id']),
    );

Map<String, dynamic> _$$QuickAcceptDataModelImplToJson(
        _$QuickAcceptDataModelImpl instance) =>
    <String, dynamic>{
      'request': instance.request,
      'order_id': instance.orderId,
    };
