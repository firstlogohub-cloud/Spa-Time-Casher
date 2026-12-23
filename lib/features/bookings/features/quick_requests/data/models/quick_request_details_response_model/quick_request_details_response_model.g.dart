// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_request_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickRequestDetailsResponseModelImpl
    _$$QuickRequestDetailsResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$QuickRequestDetailsResponseModelImpl(
          message: json['message'] as String?,
          data: json['data'] == null
              ? null
              : QuickRequestModel.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$QuickRequestDetailsResponseModelImplToJson(
        _$QuickRequestDetailsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
