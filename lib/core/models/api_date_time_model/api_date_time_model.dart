// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'api_date_time_model.freezed.dart';
// part 'api_date_time_model.g.dart';
//
// /// Date-time object returned by the v2 APIs, e.g.
// /// `{"date": "2026-10-05", "time": "13:52", "iso": "...", "datetime": "2026-10-05 13:52"}`.
// @freezed
// class ApiDateTimeModel with _$ApiDateTimeModel {
//   const factory ApiDateTimeModel({
//     @JsonKey(name: 'date') String? date,
//     @JsonKey(name: 'time') String? time,
//     @JsonKey(name: 'iso') String? iso,
//     @JsonKey(name: 'datetime') String? datetime,
//   }) = _ApiDateTimeModel;
//
//   factory ApiDateTimeModel.fromJson(Map<String, dynamic> json) =>
//       _$ApiDateTimeModelFromJson(json);
// }
