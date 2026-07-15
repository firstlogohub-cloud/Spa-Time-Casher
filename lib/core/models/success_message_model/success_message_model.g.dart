// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'success_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SuccessMessageModelImpl _$$SuccessMessageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SuccessMessageModelImpl(
      message: json['message'] as String?,
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SuccessMessageModelImplToJson(
        _$SuccessMessageModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'code': instance.code,
    };
