import 'package:freezed_annotation/freezed_annotation.dart';
part 'localization_model.freezed.dart';
part 'localization_model.g.dart';
@freezed
class LocalizationModel with _$LocalizationModel{
  const factory LocalizationModel({
    @JsonKey(name: "en")
    String ?en,
    @JsonKey(name: "ar")
    String? ar,
  }) = _LocalizationModel;

  factory LocalizationModel.fromJson(Map<String, dynamic> json) => _$LocalizationModelFromJson(json);
  }