// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_ticket_reasons_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CancelTicketReasonsResponseModelImpl
    _$$CancelTicketReasonsResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$CancelTicketReasonsResponseModelImpl(
          reasons: (json['Reasons'] as List<dynamic>?)
              ?.map((e) =>
                  e == null ? null : Reason.fromJson(e as Map<String, dynamic>))
              .toList(),
          code: (json['code'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$CancelTicketReasonsResponseModelImplToJson(
        _$CancelTicketReasonsResponseModelImpl instance) =>
    <String, dynamic>{
      'Reasons': instance.reasons,
      'code': instance.code,
    };

_$ReasonImpl _$$ReasonImplFromJson(Map<String, dynamic> json) => _$ReasonImpl(
      id: (json['id'] as num?)?.toInt(),
      message: json['message'] == null
          ? null
          : LocalizationModel.fromJson(json['message'] as Map<String, dynamic>),
      type: json['type'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$ReasonImplToJson(_$ReasonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'type': instance.type,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
