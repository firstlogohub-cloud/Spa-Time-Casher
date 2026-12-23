import 'package:freezed_annotation/freezed_annotation.dart';

import '../quick_requests_response_model/quick_requests_response_model.dart';

part 'quick_request_details_response_model.freezed.dart';
part 'quick_request_details_response_model.g.dart';

@freezed
class QuickRequestDetailsResponseModel with _$QuickRequestDetailsResponseModel {
  const factory QuickRequestDetailsResponseModel({
    String? message,
    QuickRequestModel? data,
  }) = _QuickRequestDetailsResponseModel;

  factory QuickRequestDetailsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickRequestDetailsResponseModelFromJson(json);
}
