// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_shifts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeeShiftsResponseModelImpl _$$EmployeeShiftsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EmployeeShiftsResponseModelImpl(
      centerShift: json['center_shift'] == null
          ? null
          : CenterShift.fromJson(json['center_shift'] as Map<String, dynamic>),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$EmployeeShiftsResponseModelImplToJson(
        _$EmployeeShiftsResponseModelImpl instance) =>
    <String, dynamic>{
      'center_shift': instance.centerShift,
      'code': instance.code,
    };

_$CenterShiftImpl _$$CenterShiftImplFromJson(Map<String, dynamic> json) =>
    _$CenterShiftImpl(
      shifts: (json['shifts'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : Shift.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CenterShiftImplToJson(_$CenterShiftImpl instance) =>
    <String, dynamic>{
      'shifts': instance.shifts,
    };

_$ShiftImpl _$$ShiftImplFromJson(Map<String, dynamic> json) => _$ShiftImpl(
      id: (json['id'] as num?)?.toInt(),
      startHour: json['start_hour'] as String?,
      endHour: json['end_hour'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      pivot: json['pivot'] == null
          ? null
          : Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ShiftImplToJson(_$ShiftImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'start_hour': instance.startHour,
      'end_hour': instance.endHour,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'pivot': instance.pivot,
    };

_$PivotImpl _$$PivotImplFromJson(Map<String, dynamic> json) => _$PivotImpl(
      centerId: (json['center_id'] as num?)?.toInt(),
      shiftId: (json['shift_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PivotImplToJson(_$PivotImpl instance) =>
    <String, dynamic>{
      'center_id': instance.centerId,
      'shift_id': instance.shiftId,
    };
