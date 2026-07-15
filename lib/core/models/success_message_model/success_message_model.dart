
import 'package:freezed_annotation/freezed_annotation.dart';

part 'success_message_model.freezed.dart';
part 'success_message_model.g.dart';


@freezed
class SuccessMessageModel with _$SuccessMessageModel {
  const factory SuccessMessageModel({
    @JsonKey(name: "message")
    String ?message,
    @JsonKey(name: "code")
    int? code,
  }) = _SuccessMessageModel;

  factory SuccessMessageModel.fromJson(Map<String, dynamic> json) => _$SuccessMessageModelFromJson(json);
}
