// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_schedule_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeeScheduleResponseModelImpl
    _$$EmployeeScheduleResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$EmployeeScheduleResponseModelImpl(
          employeeSchedule: json['employee_schedule'] == null
              ? null
              : EmployeeScheduleData.fromJson(
                  json['employee_schedule'] as Map<String, dynamic>),
          code: (json['code'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$EmployeeScheduleResponseModelImplToJson(
        _$EmployeeScheduleResponseModelImpl instance) =>
    <String, dynamic>{
      'employee_schedule': instance.employeeSchedule,
      'code': instance.code,
    };

_$EmployeeScheduleDataImpl _$$EmployeeScheduleDataImplFromJson(
        Map<String, dynamic> json) =>
    _$EmployeeScheduleDataImpl(
      employeeSchedule: (json['employee_schedule'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : EmployeeScheduleElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$EmployeeScheduleDataImplToJson(
        _$EmployeeScheduleDataImpl instance) =>
    <String, dynamic>{
      'employee_schedule': instance.employeeSchedule,
    };

_$EmployeeScheduleElementImpl _$$EmployeeScheduleElementImplFromJson(
        Map<String, dynamic> json) =>
    _$EmployeeScheduleElementImpl(
      id: (json['id'] as num?)?.toInt(),
      empId: (json['emp_id'] as num?)?.toInt(),
      centerId: (json['center_id'] as num?)?.toInt(),
      scheduleStartTime: json['schedule_start_time'] as String?,
      scheduleEndTime: json['schedule_end_time'] as String?,
      shiftStartTime: json['shift_start_time'] as String?,
      shiftEndTime: json['shift_end_time'] as String?,
      isBlock: (json['is_block'] as num?)?.toInt(),
      appointmentDate: json['appointment_date'] as String?,
      shiftId: (json['shift_id'] as num?)?.toInt(),
      blockAt: json['block_at'] as String?,
      serviceAt: json['service_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$EmployeeScheduleElementImplToJson(
        _$EmployeeScheduleElementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'emp_id': instance.empId,
      'center_id': instance.centerId,
      'schedule_start_time': instance.scheduleStartTime,
      'schedule_end_time': instance.scheduleEndTime,
      'shift_start_time': instance.shiftStartTime,
      'shift_end_time': instance.shiftEndTime,
      'is_block': instance.isBlock,
      'appointment_date': instance.appointmentDate,
      'shift_id': instance.shiftId,
      'block_at': instance.blockAt,
      'service_at': instance.serviceAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
