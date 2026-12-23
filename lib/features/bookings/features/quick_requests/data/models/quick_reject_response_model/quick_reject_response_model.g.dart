// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_reject_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickRejectResponseModelImpl _$$QuickRejectResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRejectResponseModelImpl(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : QuickRejectDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuickRejectResponseModelImplToJson(
        _$QuickRejectResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$QuickRejectDataModelImpl _$$QuickRejectDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRejectDataModelImpl(
      request: json['request'] == null
          ? null
          : QuickRequestModel.fromJson(json['request'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuickRejectDataModelImplToJson(
        _$QuickRejectDataModelImpl instance) =>
    <String, dynamic>{
      'request': instance.request,
    };
