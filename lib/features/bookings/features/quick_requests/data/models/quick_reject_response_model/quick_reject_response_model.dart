import 'package:freezed_annotation/freezed_annotation.dart';

import '../quick_requests_response_model/quick_requests_response_model.dart';

part 'quick_reject_response_model.freezed.dart';
part 'quick_reject_response_model.g.dart';

@freezed
class QuickRejectResponseModel with _$QuickRejectResponseModel {
  const factory QuickRejectResponseModel({
    String? message,
    QuickRejectDataModel? data,
  }) = _QuickRejectResponseModel;

  factory QuickRejectResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickRejectResponseModelFromJson(json);
}

@freezed
class QuickRejectDataModel with _$QuickRejectDataModel {
  const factory QuickRejectDataModel({
    QuickRequestModel? request,
  }) = _QuickRejectDataModel;

  factory QuickRejectDataModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickRejectDataModelFromJson(json);
}
