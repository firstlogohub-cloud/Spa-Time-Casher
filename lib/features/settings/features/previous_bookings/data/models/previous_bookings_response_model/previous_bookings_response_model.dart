
import 'package:freezed_annotation/freezed_annotation.dart';

part 'previous_bookings_response_model.freezed.dart';
part 'previous_bookings_response_model.g.dart';

@freezed
class PreviousBookingsResponseModel with _$PreviousBookingsResponseModel {
  const factory PreviousBookingsResponseModel({
    @JsonKey(name: "order")
    List<PreviousBookingsOrder?>? order,
    @JsonKey(name: "code")
    int? code,
  }) = _PreviousBookingsResponseModel;

  factory PreviousBookingsResponseModel.fromJson(Map<String, dynamic> json) => _$PreviousBookingsResponseModelFromJson(json);
}

@freezed
class PreviousBookingsOrder with _$PreviousBookingsOrder {
  const factory PreviousBookingsOrder({
    @JsonKey(name: "number")
    int ?number,
    @JsonKey(name: "order_type")
    String? orderType,
    @JsonKey(name: "status")
    int ?status,
    @JsonKey(name: "date")
    String? date,
    @JsonKey(name: "client")
    String ?client,
  }) = _PreviousBookingsOrder;

  factory PreviousBookingsOrder.fromJson(Map<String, dynamic> json) => _$PreviousBookingsOrderFromJson(json);
}
