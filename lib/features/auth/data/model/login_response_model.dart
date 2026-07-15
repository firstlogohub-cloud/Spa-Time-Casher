import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

@freezed
class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    @JsonKey(name: 'center') List<CenterData?>? center,
    @JsonKey(name: 'cashier') List<CashierData?>? cashier,
    @JsonKey(name: 'token') String? token,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}

@freezed
class CashierData with _$CashierData {
  const factory CashierData({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'name') LocalizedName? name,
    @JsonKey(name: 'photo_url') String? photoUrl,
  }) = _CashierData;

  factory CashierData.fromJson(Map<String, dynamic> json) => _$CashierDataFromJson(json);
}

@freezed
class LocalizedName with _$LocalizedName {
  const factory LocalizedName({
    @JsonKey(name: 'en') String? en,
    @JsonKey(name: 'ar') String? ar,
  }) = _LocalizedName;

  factory LocalizedName.fromJson(Map<String, dynamic> json) => _$LocalizedNameFromJson(json);
}

@freezed
class CenterData with _$CenterData {
  const factory CenterData({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'name') LocalizedName? name,
    @JsonKey(name: 'deleted_at') String? deletedAt,
  }) = _CenterData;

  factory CenterData.fromJson(Map<String, dynamic> json) => _$CenterDataFromJson(json);
}
