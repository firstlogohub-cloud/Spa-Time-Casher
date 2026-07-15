
import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_schedule_response_model.freezed.dart';
part 'employee_schedule_response_model.g.dart';


@freezed
class EmployeeScheduleResponseModel with _$EmployeeScheduleResponseModel {
  const factory EmployeeScheduleResponseModel({
    @JsonKey(name: "employee_schedule")
    EmployeeScheduleData? employeeSchedule,
    @JsonKey(name: "code")
    int ?code,
  }) = _EmployeeScheduleResponseModel;

  factory EmployeeScheduleResponseModel.fromJson(Map<String, dynamic> json) => _$EmployeeScheduleResponseModelFromJson(json);
}

@freezed
class EmployeeScheduleData with _$EmployeeScheduleData{
  const factory EmployeeScheduleData({
    @JsonKey(name: "employee_schedule")
    List<EmployeeScheduleElement?>? employeeSchedule,
  }) = _EmployeeScheduleData;

  factory EmployeeScheduleData.fromJson(Map<String, dynamic> json) => _$EmployeeScheduleDataFromJson(json);
}

@freezed
class EmployeeScheduleElement with _$EmployeeScheduleElement {
  const factory EmployeeScheduleElement({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "emp_id")
    int? empId,
    @JsonKey(name: "center_id")
    int ?centerId,
    @JsonKey(name: "schedule_start_time")
    String? scheduleStartTime,
    @JsonKey(name: "schedule_end_time")
    String ?scheduleEndTime,
    @JsonKey(name: "shift_start_time")
    String ?shiftStartTime,
    @JsonKey(name: "shift_end_time")
    String? shiftEndTime,
    @JsonKey(name: "is_block")
    int? isBlock,
    @JsonKey(name: "appointment_date")
    String? appointmentDate,
    @JsonKey(name: "shift_id")
    int? shiftId,
    @JsonKey(name: "block_at")
    String? blockAt,
    @JsonKey(name: "service_at")
    String ?serviceAt,
    @JsonKey(name: "created_at")
    String? createdAt,
    @JsonKey(name: "updated_at")
    String ?updatedAt,
  }) = _EmployeeScheduleElement;

  factory EmployeeScheduleElement.fromJson(Map<String, dynamic> json) => _$EmployeeScheduleElementFromJson(json);
}
