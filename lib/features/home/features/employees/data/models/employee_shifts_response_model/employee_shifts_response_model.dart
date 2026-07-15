
import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_shifts_response_model.freezed.dart';
part 'employee_shifts_response_model.g.dart';


@freezed
class EmployeeShiftsResponseModel with _$EmployeeShiftsResponseModel {
  const factory EmployeeShiftsResponseModel({
    @JsonKey(name: "center_shift")
    CenterShift? centerShift,
    @JsonKey(name: "code")
    int ?code,
  }) = _EmployeeShiftsResponseModel;

  factory EmployeeShiftsResponseModel.fromJson(Map<String, dynamic> json) => _$EmployeeShiftsResponseModelFromJson(json);
}

@freezed
class CenterShift with _$CenterShift {
  const factory CenterShift({
    @JsonKey(name: "shifts")
    List<Shift?>? shifts,
  }) = _CenterShift;

  factory CenterShift.fromJson(Map<String, dynamic> json) => _$CenterShiftFromJson(json);
}

@freezed
class Shift with _$Shift {
  const factory Shift({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "start_hour")
    String ?startHour,
    @JsonKey(name: "end_hour")
    String ?endHour,
    @JsonKey(name: "created_at")
    String? createdAt,
    @JsonKey(name: "updated_at")
    String? updatedAt,
    @JsonKey(name: "pivot")
    Pivot? pivot,
  }) = _Shift;

  factory Shift.fromJson(Map<String, dynamic> json) => _$ShiftFromJson(json);
}

@freezed
class Pivot with _$Pivot {
  const factory Pivot({
    @JsonKey(name: "center_id")
    int? centerId,
    @JsonKey(name: "shift_id")
    int? shiftId,
  }) = _Pivot;

  factory Pivot.fromJson(Map<String, dynamic> json) => _$PivotFromJson(json);
}
