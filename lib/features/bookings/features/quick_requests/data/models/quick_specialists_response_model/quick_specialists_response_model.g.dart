// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_specialists_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickSpecialistsResponseModelImpl
    _$$QuickSpecialistsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$QuickSpecialistsResponseModelImpl(
          message: json['message'] as String?,
          data: json['data'] == null
              ? null
              : QuickSpecialistsDataModel.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$QuickSpecialistsResponseModelImplToJson(
        _$QuickSpecialistsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$QuickSpecialistsDataModelImpl _$$QuickSpecialistsDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickSpecialistsDataModelImpl(
      specialists: (json['specialists'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : QuickSpecialistModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$QuickSpecialistsDataModelImplToJson(
        _$QuickSpecialistsDataModelImpl instance) =>
    <String, dynamic>{
      'specialists': instance.specialists,
    };

_$QuickSpecialistModelImpl _$$QuickSpecialistModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickSpecialistModelImpl(
      id: parseFlexibleInt(json['id']),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
      photo: json['photo'] as String?,
      availability: json['availability'] as String?,
      availableFrom: json['available_from'] as String?,
      slots:
          (json['slots'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$QuickSpecialistModelImplToJson(
        _$QuickSpecialistModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo': instance.photo,
      'availability': instance.availability,
      'available_from': instance.availableFrom,
      'slots': instance.slots,
    };
