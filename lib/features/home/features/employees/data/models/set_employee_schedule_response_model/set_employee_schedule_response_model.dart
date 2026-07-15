import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_employee_schedule_response_model.freezed.dart';
part 'set_employee_schedule_response_model.g.dart';

@freezed
class SetEmployeeScheduleResponseModel with _$SetEmployeeScheduleResponseModel {
  const factory SetEmployeeScheduleResponseModel({
    @JsonKey(name: "employee_schedule")
    EmployeeSchedule? employeeSchedule,
    @JsonKey(name: "code")
    int? code,
  }) = _SetEmployeeScheduleResponseModel;

  factory SetEmployeeScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SetEmployeeScheduleResponseModelFromJson(json);
}

@freezed
class EmployeeSchedule with _$EmployeeSchedule {
  const factory EmployeeSchedule({
    @JsonKey(name: "employee_scheduled")
    List<EmployeeScheduled>? employeeScheduled,
  }) = _EmployeeSchedule;

  factory EmployeeSchedule.fromJson(Map<String, dynamic> json) =>
      _$EmployeeScheduleFromJson(json);
}

@freezed
class EmployeeScheduled with _$EmployeeScheduled {
  const factory EmployeeScheduled({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "emp_id")
    int? empId,
    @JsonKey(name: "center_id")
    int? centerId,
    @JsonKey(name: "schedule_start_time")
    String? scheduleStartTime,
    @JsonKey(name: "schedule_end_time")
    String? scheduleEndTime,
    @JsonKey(name: "shift_start_time")
    String? shiftStartTime,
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
    String? serviceAt,
    @JsonKey(name: "created_at")
    String? createdAt,
    @JsonKey(name: "updated_at")
    String? updatedAt,
  }) = _EmployeeScheduled;

  factory EmployeeScheduled.fromJson(Map<String, dynamic> json) =>
      _$EmployeeScheduledFromJson(json);
}
