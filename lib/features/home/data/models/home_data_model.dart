// import '../../domain/entities/specialist.dart';
// import 'specialist_model.dart';
//
// /// نموذج استجابة الـ API للصفحة الرئيسية (أخصائيون + ساعات العمل).
// class HomeDataModel {
//   final List<SpecialistModel> specialists;
//   final WorkingHoursModel? workingHours;
//
//   const HomeDataModel({
//     required this.specialists,
//     this.workingHour s,
//   });
//
//   HomeData toEntity() {
//     return HomeData(
//       specialists: specialists.map((e) => e.toEntity()).toList(),
//       workingHours: workingHours?.toEntity() ??
//           const WorkingHours(from: '', to: ''),
//     );
//   }
//
//   factory HomeDataModel.fromJson(Map<String, dynamic> json) {
//     return HomeDataModel(
//       specialists: _parseSpecialistsList(json),
//       workingHours: _parseWorkingHours(json),
//     );
//   }
//
//   factory HomeDataModel.fromSpecialistsList(List<dynamic> list) {
//     return HomeDataModel(
//       specialists: list
//           .whereType<Map>()
//           .map((e) => SpecialistModel.fromJson(_normalizeSpecialistMap(e)))
//           .toList(),
//     );
//   }
//
//   static List<SpecialistModel> _parseSpecialistsList(Map<String, dynamic> json) {
//     final dynamic raw =
//         json['specialists'] ?? json['employees'] ?? json['data'] ?? json['items'];
//
//     if (raw is List) {
//       return raw
//           .whereType<Map>()
//           .map((e) => SpecialistModel.fromJson(_normalizeSpecialistMap(e)))
//           .toList();
//     }
//
//     if (json.containsKey('id') && json.containsKey('name')) {
//       return [SpecialistModel.fromJson(_normalizeSpecialistMap(json))];
//     }
//
//     return [];
//   }
//
//   static WorkingHoursModel? _parseWorkingHours(Map<String, dynamic> json) {
//     final dynamic raw =
//         json['working_hours'] ?? json['workingHours'] ?? json['hours'];
//
//     if (raw is Map) {
//       return WorkingHoursModel.fromJson(Map<String, dynamic>.from(raw));
//     }
//
//     if (json['from'] != null || json['to'] != null) {
//       return WorkingHoursModel.fromJson(json);
//     }
//
//     return null;
//   }
//
//   static Map<String, dynamic> _normalizeSpecialistMap(Map<dynamic, dynamic> raw) {
//     final map = Map<String, dynamic>.from(raw);
//     return {
//       'id': map['id']?.toString() ??
//           map['specialist_id']?.toString() ??
//           map['_id']?.toString() ??
//           '',
//       'name': map['name'] ?? map['specialist_name'] ?? map['full_name'] ?? '',
//       'shift_time': map['shift_time'] ??
//           map['shift'] ??
//           map['working_time'] ??
//           map['schedule'] ??
//           '',
//       'status': map['status'] ?? map['availability'] ?? 'available',
//       'image_url': map['image_url'] ?? map['image'] ?? map['avatar'] ?? map['photo'],
//     };
//   }
// }
// To parse this JSON data, do
//
//     final homeDataModel = homeDataModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:spatime_cashier/core/models/localization_model.dart';

part 'home_data_model.freezed.dart';
part 'home_data_model.g.dart';

@freezed
class HomeDataModel with _$HomeDataModel {
  const factory HomeDataModel({
    @JsonKey(name: "employees")
    Employees? employees,
    @JsonKey(name: "code")
    int? code,
  }) = _HomeDataModel;

  factory HomeDataModel.fromJson(Map<String, dynamic> json) => _$HomeDataModelFromJson(json);
}

@freezed
class Employees with _$Employees {
  const factory Employees({
    @JsonKey(name: "employees")
    List<EmployeesData?> ?employees,
    @JsonKey(name: "center")
    List<CenterData?>? center,
  }) = _Employees;

  factory Employees.fromJson(Map<String, dynamic> json) => _$EmployeesFromJson(json);
}

@freezed
class CenterData with _$CenterData {
  const factory CenterData({
    @JsonKey(name: "is_online")
    int? isOnline,
    @JsonKey(name: "logo")
    String? logo,
  }) = _CenterData;

  factory CenterData.fromJson(Map<String, dynamic> json) => _$CenterDataFromJson(json);
}

@freezed
class EmployeesData with _$EmployeesData {
  const factory EmployeesData({
    @JsonKey(name: "id")
    int ?id,
    @JsonKey(name: "shift_id")
    int ?shiftId,
    @JsonKey(name: "employees")
    List<EmployeeData?> ?employee,
    @JsonKey(name: "shifts")
    Shifts ?shifts,
  }) = _EmployeesData;

  factory EmployeesData.fromJson(Map<String, dynamic> json) => _$EmployeesDataFromJson(json);
}

@freezed
class EmployeeData with _$EmployeeData {
  const factory EmployeeData({
    @JsonKey(name: "id")
    int ?id,
    @JsonKey(name: "name")
    LocalizationModel ?name,
    @JsonKey(name: "photo")
    String? photo,
    @JsonKey(name: "gender")
    String ?gender,
    @JsonKey(name: "status")
    int ?status,
    @JsonKey(name: "center_shift_id")
    int? centerShiftId,
    @JsonKey(name: "photo_url")
    String ?photoUrl,
  }) = _EmployeeData;

  factory EmployeeData.fromJson(Map<String, dynamic> json) => _$EmployeeDataFromJson(json);
}



@freezed
class Shifts with _$Shifts {
  const factory Shifts({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "start_hour")
    String? startHour,
    @JsonKey(name: "end_hour")
    String? endHour,
  }) = _Shifts;

  factory Shifts.fromJson(Map<String, dynamic> json) => _$ShiftsFromJson(json);
}
