// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeDataModelImpl _$$HomeDataModelImplFromJson(Map<String, dynamic> json) =>
    _$HomeDataModelImpl(
      employees: json['employees'] == null
          ? null
          : Employees.fromJson(json['employees'] as Map<String, dynamic>),
      code: (json['code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$HomeDataModelImplToJson(_$HomeDataModelImpl instance) =>
    <String, dynamic>{
      'employees': instance.employees,
      'code': instance.code,
    };

_$EmployeesImpl _$$EmployeesImplFromJson(Map<String, dynamic> json) =>
    _$EmployeesImpl(
      employees: (json['employees'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : EmployeesData.fromJson(e as Map<String, dynamic>))
          .toList(),
      center: (json['center'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : CenterData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$EmployeesImplToJson(_$EmployeesImpl instance) =>
    <String, dynamic>{
      'employees': instance.employees,
      'center': instance.center,
    };

_$CenterDataImpl _$$CenterDataImplFromJson(Map<String, dynamic> json) =>
    _$CenterDataImpl(
      isOnline: (json['is_online'] as num?)?.toInt(),
      logo: json['logo'] as String?,
    );

Map<String, dynamic> _$$CenterDataImplToJson(_$CenterDataImpl instance) =>
    <String, dynamic>{
      'is_online': instance.isOnline,
      'logo': instance.logo,
    };

_$EmployeesDataImpl _$$EmployeesDataImplFromJson(Map<String, dynamic> json) =>
    _$EmployeesDataImpl(
      id: (json['id'] as num?)?.toInt(),
      shiftId: (json['shift_id'] as num?)?.toInt(),
      employee: (json['employees'] as List<dynamic>?)
          ?.map((e) => e == null
              ? null
              : EmployeeData.fromJson(e as Map<String, dynamic>))
          .toList(),
      shifts: json['shifts'] == null
          ? null
          : Shifts.fromJson(json['shifts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$EmployeesDataImplToJson(_$EmployeesDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shift_id': instance.shiftId,
      'employees': instance.employee,
      'shifts': instance.shifts,
    };

_$EmployeeDataImpl _$$EmployeeDataImplFromJson(Map<String, dynamic> json) =>
    _$EmployeeDataImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
      photo: json['photo'] as String?,
      gender: json['gender'] as String?,
      status: (json['status'] as num?)?.toInt(),
      centerShiftId: (json['center_shift_id'] as num?)?.toInt(),
      photoUrl: json['photo_url'] as String?,
    );

Map<String, dynamic> _$$EmployeeDataImplToJson(_$EmployeeDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo': instance.photo,
      'gender': instance.gender,
      'status': instance.status,
      'center_shift_id': instance.centerShiftId,
      'photo_url': instance.photoUrl,
    };

_$ShiftsImpl _$$ShiftsImplFromJson(Map<String, dynamic> json) => _$ShiftsImpl(
      id: (json['id'] as num?)?.toInt(),
      startHour: json['start_hour'] as String?,
      endHour: json['end_hour'] as String?,
    );

Map<String, dynamic> _$$ShiftsImplToJson(_$ShiftsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'start_hour': instance.startHour,
      'end_hour': instance.endHour,
    };
