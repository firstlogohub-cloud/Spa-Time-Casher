import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_bookings_response_model.freezed.dart';
part 'today_bookings_response_model.g.dart';

@freezed
class TodayBookingsResponseModel with _$TodayBookingsResponseModel {
  const factory TodayBookingsResponseModel({
    @JsonKey(name: 'order') List<OrderModel>? order,
    @JsonKey(name: 'code') int? code,
  }) = _TodayBookingsResponseModel;

  factory TodayBookingsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TodayBookingsResponseModelFromJson(json);
}

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: 'number') int? number,
    @JsonKey(name: 'order_type') String? orderType,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'date') String? date,
    @JsonKey(name: 'client') String? client,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}
