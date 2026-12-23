
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:spatime_cashier/core/models/localization_model.dart';

part 'booking_details_response_model.freezed.dart';
part 'booking_details_response_model.g.dart';


@freezed
class BookingDetailsResponseModel with _$BookingDetailsResponseModel {
  const factory BookingDetailsResponseModel({
    @JsonKey(name: "today_order")
    List<TodayOrder?>? todayOrder,
    @JsonKey(name: "code")
    int? code,
  }) = _BookingDetailsResponseModel;

  factory BookingDetailsResponseModel.fromJson(Map<String, dynamic> json) => _$BookingDetailsResponseModelFromJson(json);
}

@freezed
class TodayOrder with _$TodayOrder {
  const factory TodayOrder({
    @JsonKey(name: "number")
    int ?number,
    @JsonKey(name: "order_type")
    String? orderType,
    @JsonKey(name: "status")
    int? status,
    @JsonKey(name: "date")
    String? date,
    @JsonKey(name: "client")
    String ?client,
    @JsonKey(name: "mobile_no")
    String? mobileNo,
    @JsonKey(name: "lng")
    String? lng,
    @JsonKey(name: "lat")
    String? lat,
    @JsonKey(name: "payment_method")
    String ?paymentMethod,
    @JsonKey(name: "total")
    String? total,
    @JsonKey(name: "ticket_id")
    int? ticketId,
    @JsonKey(name: "reason")
    LocalizationModel? reason,
    @JsonKey(name: "packages")
    String? packages,
    @JsonKey(name: "services")
    BookDetailsServices ?services,
    @JsonKey(name: "employees")
    BookDetailsEmployees? employees,
    @JsonKey(name: "start_time")
    String? startTime,
    @JsonKey(name: "end_time")
    String ?endTime,
  }) = _TodayOrder;

  factory TodayOrder.fromJson(Map<String, dynamic> json) => _$TodayOrderFromJson({
        ...json,
        'total': _flexibleText(json['total']),
        'packages': _flexibleText(json['packages']),
        // Stored as text (orders.lat / orders.longt); a number is read too.
        'lat': _flexibleText(json['lat']),
        'lng': _flexibleText(json['lng']),
      });
}

@freezed
class BookDetailsEmployees with _$BookDetailsEmployees {
  const factory BookDetailsEmployees({
    @JsonKey(name: "id")
    int ?id,
    @JsonKey(name: "name")
    LocalizationModel? name,
    @JsonKey(name: "photo")
    String? photo,
    @JsonKey(name: "photo_url")
    String? photoUrl,
  }) = _BookDetailsEmployees;

  factory BookDetailsEmployees.fromJson(Map<String, dynamic> json) => _$BookDetailsEmployeesFromJson(json);
}



@freezed
class BookDetailsServices with _$BookDetailsServices {
  const factory BookDetailsServices({
    @JsonKey(name: "id")
    int ?id,
    @JsonKey(name: "name")
    LocalizationModel? name,
  }) = _BookDetailsServices;

  factory BookDetailsServices.fromJson(Map<String, dynamic> json) => _$BookDetailsServicesFromJson(json);
}

String? _flexibleText(Object? value) {
  if (value == null || value is String) return value as String?;
  if (value is num || value is bool) return value.toString();
  return jsonEncode(value);
}
