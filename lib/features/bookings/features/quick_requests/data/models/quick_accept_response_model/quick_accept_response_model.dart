import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/utils/json_num.dart';
import '../quick_requests_response_model/quick_requests_response_model.dart';

part 'quick_accept_response_model.freezed.dart';
part 'quick_accept_response_model.g.dart';

@freezed
class QuickAcceptResponseModel with _$QuickAcceptResponseModel {
  const factory QuickAcceptResponseModel({
    String? message,
    QuickAcceptDataModel? data,
  }) = _QuickAcceptResponseModel;

  factory QuickAcceptResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickAcceptResponseModelFromJson(json);
}

@freezed
class QuickAcceptDataModel with _$QuickAcceptDataModel {
  const factory QuickAcceptDataModel({
    @JsonKey(fromJson: tryParseQuickRequest) QuickRequestModel? request,
    @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) int? orderId,
  }) = _QuickAcceptDataModel;

  factory QuickAcceptDataModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickAcceptDataModelFromJson(json);
}
