// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseModelImpl _$$LoginResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LoginResponseModelImpl(
      center: (json['center'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : CenterData.fromJson(e as Map<String, dynamic>))
          .toList(),
      cashier: (json['cashier'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : CashierData.fromJson(e as Map<String, dynamic>))
          .toList(),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$LoginResponseModelImplToJson(
        _$LoginResponseModelImpl instance) =>
    <String, dynamic>{
      'center': instance.center,
      'cashier': instance.cashier,
      'token': instance.token,
    };

_$CashierDataImpl _$$CashierDataImplFromJson(Map<String, dynamic> json) =>
    _$CashierDataImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : LocalizedName.fromJson(json['name'] as Map<String, dynamic>),
      photoUrl: json['photo_url'] as String?,
    );

Map<String, dynamic> _$$CashierDataImplToJson(_$CashierDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo_url': instance.photoUrl,
    };

_$LocalizedNameImpl _$$LocalizedNameImplFromJson(Map<String, dynamic> json) =>
    _$LocalizedNameImpl(
      en: json['en'] as String?,
      ar: json['ar'] as String?,
    );

Map<String, dynamic> _$$LocalizedNameImplToJson(_$LocalizedNameImpl instance) =>
    <String, dynamic>{
      'en': instance.en,
      'ar': instance.ar,
    };

_$CenterDataImpl _$$CenterDataImplFromJson(Map<String, dynamic> json) =>
    _$CenterDataImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : LocalizedName.fromJson(json['name'] as Map<String, dynamic>),
      deletedAt: json['deleted_at'] as String?,
    );

Map<String, dynamic> _$$CenterDataImplToJson(_$CenterDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'deleted_at': instance.deletedAt,
    };
