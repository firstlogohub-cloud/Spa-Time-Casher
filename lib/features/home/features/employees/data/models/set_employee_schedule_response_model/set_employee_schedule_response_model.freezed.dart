// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_employee_schedule_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SetEmployeeScheduleResponseModel _$SetEmployeeScheduleResponseModelFromJson(
    Map<String, dynamic> json) {
  return _SetEmployeeScheduleResponseModel.fromJson(json);
}

/// @nodoc
mixin _$SetEmployeeScheduleResponseModel {
  @JsonKey(name: "employee_schedule")
  EmployeeSchedule? get employeeSchedule => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SetEmployeeScheduleResponseModelCopyWith<SetEmployeeScheduleResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetEmployeeScheduleResponseModelCopyWith<$Res> {
  factory $SetEmployeeScheduleResponseModelCopyWith(
          SetEmployeeScheduleResponseModel value,
          $Res Function(SetEmployeeScheduleResponseModel) then) =
      _$SetEmployeeScheduleResponseModelCopyWithImpl<$Res,
          SetEmployeeScheduleResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule") EmployeeSchedule? employeeSchedule,
      @JsonKey(name: "code") int? code});

  $EmployeeScheduleCopyWith<$Res>? get employeeSchedule;
}

/// @nodoc
class _$SetEmployeeScheduleResponseModelCopyWithImpl<$Res,
        $Val extends SetEmployeeScheduleResponseModel>
    implements $SetEmployeeScheduleResponseModelCopyWith<$Res> {
  _$SetEmployeeScheduleResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeSchedule = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      employeeSchedule: freezed == employeeSchedule
          ? _value.employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as EmployeeSchedule?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EmployeeScheduleCopyWith<$Res>? get employeeSchedule {
    if (_value.employeeSchedule == null) {
      return null;
    }

    return $EmployeeScheduleCopyWith<$Res>(_value.employeeSchedule!, (value) {
      return _then(_value.copyWith(employeeSchedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SetEmployeeScheduleResponseModelImplCopyWith<$Res>
    implements $SetEmployeeScheduleResponseModelCopyWith<$Res> {
  factory _$$SetEmployeeScheduleResponseModelImplCopyWith(
          _$SetEmployeeScheduleResponseModelImpl value,
          $Res Function(_$SetEmployeeScheduleResponseModelImpl) then) =
      __$$SetEmployeeScheduleResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule") EmployeeSchedule? employeeSchedule,
      @JsonKey(name: "code") int? code});

  @override
  $EmployeeScheduleCopyWith<$Res>? get employeeSchedule;
}

/// @nodoc
class __$$SetEmployeeScheduleResponseModelImplCopyWithImpl<$Res>
    extends _$SetEmployeeScheduleResponseModelCopyWithImpl<$Res,
        _$SetEmployeeScheduleResponseModelImpl>
    implements _$$SetEmployeeScheduleResponseModelImplCopyWith<$Res> {
  __$$SetEmployeeScheduleResponseModelImplCopyWithImpl(
      _$SetEmployeeScheduleResponseModelImpl _value,
      $Res Function(_$SetEmployeeScheduleResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeSchedule = freezed,
    Object? code = freezed,
  }) {
    return _then(_$SetEmployeeScheduleResponseModelImpl(
      employeeSchedule: freezed == employeeSchedule
          ? _value.employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as EmployeeSchedule?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetEmployeeScheduleResponseModelImpl
    implements _SetEmployeeScheduleResponseModel {
  const _$SetEmployeeScheduleResponseModelImpl(
      {@JsonKey(name: "employee_schedule") this.employeeSchedule,
      @JsonKey(name: "code") this.code});

  factory _$SetEmployeeScheduleResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SetEmployeeScheduleResponseModelImplFromJson(json);

  @override
  @JsonKey(name: "employee_schedule")
  final EmployeeSchedule? employeeSchedule;
  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'SetEmployeeScheduleResponseModel(employeeSchedule: $employeeSchedule, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetEmployeeScheduleResponseModelImpl &&
            (identical(other.employeeSchedule, employeeSchedule) ||
                other.employeeSchedule == employeeSchedule) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, employeeSchedule, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetEmployeeScheduleResponseModelImplCopyWith<
          _$SetEmployeeScheduleResponseModelImpl>
      get copyWith => __$$SetEmployeeScheduleResponseModelImplCopyWithImpl<
          _$SetEmployeeScheduleResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetEmployeeScheduleResponseModelImplToJson(
      this,
    );
  }
}

abstract class _SetEmployeeScheduleResponseModel
    implements SetEmployeeScheduleResponseModel {
  const factory _SetEmployeeScheduleResponseModel(
          {@JsonKey(name: "employee_schedule")
          final EmployeeSchedule? employeeSchedule,
          @JsonKey(name: "code") final int? code}) =
      _$SetEmployeeScheduleResponseModelImpl;

  factory _SetEmployeeScheduleResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$SetEmployeeScheduleResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "employee_schedule")
  EmployeeSchedule? get employeeSchedule;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$SetEmployeeScheduleResponseModelImplCopyWith<
          _$SetEmployeeScheduleResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EmployeeSchedule _$EmployeeScheduleFromJson(Map<String, dynamic> json) {
  return _EmployeeSchedule.fromJson(json);
}

/// @nodoc
mixin _$EmployeeSchedule {
  @JsonKey(name: "employee_scheduled")
  List<EmployeeScheduled>? get employeeScheduled =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeScheduleCopyWith<EmployeeSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeScheduleCopyWith<$Res> {
  factory $EmployeeScheduleCopyWith(
          EmployeeSchedule value, $Res Function(EmployeeSchedule) then) =
      _$EmployeeScheduleCopyWithImpl<$Res, EmployeeSchedule>;
  @useResult
  $Res call(
      {@JsonKey(name: "employee_scheduled")
      List<EmployeeScheduled>? employeeScheduled});
}

/// @nodoc
class _$EmployeeScheduleCopyWithImpl<$Res, $Val extends EmployeeSchedule>
    implements $EmployeeScheduleCopyWith<$Res> {
  _$EmployeeScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeScheduled = freezed,
  }) {
    return _then(_value.copyWith(
      employeeScheduled: freezed == employeeScheduled
          ? _value.employeeScheduled
          : employeeScheduled // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduled>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeeScheduleImplCopyWith<$Res>
    implements $EmployeeScheduleCopyWith<$Res> {
  factory _$$EmployeeScheduleImplCopyWith(_$EmployeeScheduleImpl value,
          $Res Function(_$EmployeeScheduleImpl) then) =
      __$$EmployeeScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employee_scheduled")
      List<EmployeeScheduled>? employeeScheduled});
}

/// @nodoc
class __$$EmployeeScheduleImplCopyWithImpl<$Res>
    extends _$EmployeeScheduleCopyWithImpl<$Res, _$EmployeeScheduleImpl>
    implements _$$EmployeeScheduleImplCopyWith<$Res> {
  __$$EmployeeScheduleImplCopyWithImpl(_$EmployeeScheduleImpl _value,
      $Res Function(_$EmployeeScheduleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeScheduled = freezed,
  }) {
    return _then(_$EmployeeScheduleImpl(
      employeeScheduled: freezed == employeeScheduled
          ? _value._employeeScheduled
          : employeeScheduled // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduled>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeScheduleImpl implements _EmployeeSchedule {
  const _$EmployeeScheduleImpl(
      {@JsonKey(name: "employee_scheduled")
      final List<EmployeeScheduled>? employeeScheduled})
      : _employeeScheduled = employeeScheduled;

  factory _$EmployeeScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeScheduleImplFromJson(json);

  final List<EmployeeScheduled>? _employeeScheduled;
  @override
  @JsonKey(name: "employee_scheduled")
  List<EmployeeScheduled>? get employeeScheduled {
    final value = _employeeScheduled;
    if (value == null) return null;
    if (_employeeScheduled is EqualUnmodifiableListView)
      return _employeeScheduled;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'EmployeeSchedule(employeeScheduled: $employeeScheduled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeScheduleImpl &&
            const DeepCollectionEquality()
                .equals(other._employeeScheduled, _employeeScheduled));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_employeeScheduled));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeScheduleImplCopyWith<_$EmployeeScheduleImpl> get copyWith =>
      __$$EmployeeScheduleImplCopyWithImpl<_$EmployeeScheduleImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeScheduleImplToJson(
      this,
    );
  }
}

abstract class _EmployeeSchedule implements EmployeeSchedule {
  const factory _EmployeeSchedule(
          {@JsonKey(name: "employee_scheduled")
          final List<EmployeeScheduled>? employeeScheduled}) =
      _$EmployeeScheduleImpl;

  factory _EmployeeSchedule.fromJson(Map<String, dynamic> json) =
      _$EmployeeScheduleImpl.fromJson;

  @override
  @JsonKey(name: "employee_scheduled")
  List<EmployeeScheduled>? get employeeScheduled;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeScheduleImplCopyWith<_$EmployeeScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeeScheduled _$EmployeeScheduledFromJson(Map<String, dynamic> json) {
  return _EmployeeScheduled.fromJson(json);
}

/// @nodoc
mixin _$EmployeeScheduled {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "emp_id")
  int? get empId => throw _privateConstructorUsedError;
  @JsonKey(name: "center_id")
  int? get centerId => throw _privateConstructorUsedError;
  @JsonKey(name: "schedule_start_time")
  String? get scheduleStartTime => throw _privateConstructorUsedError;
  @JsonKey(name: "schedule_end_time")
  String? get scheduleEndTime => throw _privateConstructorUsedError;
  @JsonKey(name: "shift_start_time")
  String? get shiftStartTime => throw _privateConstructorUsedError;
  @JsonKey(name: "shift_end_time")
  String? get shiftEndTime => throw _privateConstructorUsedError;
  @JsonKey(name: "is_block")
  int? get isBlock => throw _privateConstructorUsedError;
  @JsonKey(name: "appointment_date")
  String? get appointmentDate => throw _privateConstructorUsedError;
  @JsonKey(name: "shift_id")
  int? get shiftId => throw _privateConstructorUsedError;
  @JsonKey(name: "block_at")
  String? get blockAt => throw _privateConstructorUsedError;
  @JsonKey(name: "service_at")
  String? get serviceAt => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeScheduledCopyWith<EmployeeScheduled> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeScheduledCopyWith<$Res> {
  factory $EmployeeScheduledCopyWith(
          EmployeeScheduled value, $Res Function(EmployeeScheduled) then) =
      _$EmployeeScheduledCopyWithImpl<$Res, EmployeeScheduled>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "emp_id") int? empId,
      @JsonKey(name: "center_id") int? centerId,
      @JsonKey(name: "schedule_start_time") String? scheduleStartTime,
      @JsonKey(name: "schedule_end_time") String? scheduleEndTime,
      @JsonKey(name: "shift_start_time") String? shiftStartTime,
      @JsonKey(name: "shift_end_time") String? shiftEndTime,
      @JsonKey(name: "is_block") int? isBlock,
      @JsonKey(name: "appointment_date") String? appointmentDate,
      @JsonKey(name: "shift_id") int? shiftId,
      @JsonKey(name: "block_at") String? blockAt,
      @JsonKey(name: "service_at") String? serviceAt,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt});
}

/// @nodoc
class _$EmployeeScheduledCopyWithImpl<$Res, $Val extends EmployeeScheduled>
    implements $EmployeeScheduledCopyWith<$Res> {
  _$EmployeeScheduledCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? empId = freezed,
    Object? centerId = freezed,
    Object? scheduleStartTime = freezed,
    Object? scheduleEndTime = freezed,
    Object? shiftStartTime = freezed,
    Object? shiftEndTime = freezed,
    Object? isBlock = freezed,
    Object? appointmentDate = freezed,
    Object? shiftId = freezed,
    Object? blockAt = freezed,
    Object? serviceAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      empId: freezed == empId
          ? _value.empId
          : empId // ignore: cast_nullable_to_non_nullable
              as int?,
      centerId: freezed == centerId
          ? _value.centerId
          : centerId // ignore: cast_nullable_to_non_nullable
              as int?,
      scheduleStartTime: freezed == scheduleStartTime
          ? _value.scheduleStartTime
          : scheduleStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduleEndTime: freezed == scheduleEndTime
          ? _value.scheduleEndTime
          : scheduleEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftStartTime: freezed == shiftStartTime
          ? _value.shiftStartTime
          : shiftStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftEndTime: freezed == shiftEndTime
          ? _value.shiftEndTime
          : shiftEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isBlock: freezed == isBlock
          ? _value.isBlock
          : isBlock // ignore: cast_nullable_to_non_nullable
              as int?,
      appointmentDate: freezed == appointmentDate
          ? _value.appointmentDate
          : appointmentDate // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      blockAt: freezed == blockAt
          ? _value.blockAt
          : blockAt // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceAt: freezed == serviceAt
          ? _value.serviceAt
          : serviceAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeeScheduledImplCopyWith<$Res>
    implements $EmployeeScheduledCopyWith<$Res> {
  factory _$$EmployeeScheduledImplCopyWith(_$EmployeeScheduledImpl value,
          $Res Function(_$EmployeeScheduledImpl) then) =
      __$$EmployeeScheduledImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "emp_id") int? empId,
      @JsonKey(name: "center_id") int? centerId,
      @JsonKey(name: "schedule_start_time") String? scheduleStartTime,
      @JsonKey(name: "schedule_end_time") String? scheduleEndTime,
      @JsonKey(name: "shift_start_time") String? shiftStartTime,
      @JsonKey(name: "shift_end_time") String? shiftEndTime,
      @JsonKey(name: "is_block") int? isBlock,
      @JsonKey(name: "appointment_date") String? appointmentDate,
      @JsonKey(name: "shift_id") int? shiftId,
      @JsonKey(name: "block_at") String? blockAt,
      @JsonKey(name: "service_at") String? serviceAt,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt});
}

/// @nodoc
class __$$EmployeeScheduledImplCopyWithImpl<$Res>
    extends _$EmployeeScheduledCopyWithImpl<$Res, _$EmployeeScheduledImpl>
    implements _$$EmployeeScheduledImplCopyWith<$Res> {
  __$$EmployeeScheduledImplCopyWithImpl(_$EmployeeScheduledImpl _value,
      $Res Function(_$EmployeeScheduledImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? empId = freezed,
    Object? centerId = freezed,
    Object? scheduleStartTime = freezed,
    Object? scheduleEndTime = freezed,
    Object? shiftStartTime = freezed,
    Object? shiftEndTime = freezed,
    Object? isBlock = freezed,
    Object? appointmentDate = freezed,
    Object? shiftId = freezed,
    Object? blockAt = freezed,
    Object? serviceAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$EmployeeScheduledImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      empId: freezed == empId
          ? _value.empId
          : empId // ignore: cast_nullable_to_non_nullable
              as int?,
      centerId: freezed == centerId
          ? _value.centerId
          : centerId // ignore: cast_nullable_to_non_nullable
              as int?,
      scheduleStartTime: freezed == scheduleStartTime
          ? _value.scheduleStartTime
          : scheduleStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduleEndTime: freezed == scheduleEndTime
          ? _value.scheduleEndTime
          : scheduleEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftStartTime: freezed == shiftStartTime
          ? _value.shiftStartTime
          : shiftStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftEndTime: freezed == shiftEndTime
          ? _value.shiftEndTime
          : shiftEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isBlock: freezed == isBlock
          ? _value.isBlock
          : isBlock // ignore: cast_nullable_to_non_nullable
              as int?,
      appointmentDate: freezed == appointmentDate
          ? _value.appointmentDate
          : appointmentDate // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      blockAt: freezed == blockAt
          ? _value.blockAt
          : blockAt // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceAt: freezed == serviceAt
          ? _value.serviceAt
          : serviceAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeScheduledImpl implements _EmployeeScheduled {
  const _$EmployeeScheduledImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "emp_id") this.empId,
      @JsonKey(name: "center_id") this.centerId,
      @JsonKey(name: "schedule_start_time") this.scheduleStartTime,
      @JsonKey(name: "schedule_end_time") this.scheduleEndTime,
      @JsonKey(name: "shift_start_time") this.shiftStartTime,
      @JsonKey(name: "shift_end_time") this.shiftEndTime,
      @JsonKey(name: "is_block") this.isBlock,
      @JsonKey(name: "appointment_date") this.appointmentDate,
      @JsonKey(name: "shift_id") this.shiftId,
      @JsonKey(name: "block_at") this.blockAt,
      @JsonKey(name: "service_at") this.serviceAt,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "updated_at") this.updatedAt});

  factory _$EmployeeScheduledImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeScheduledImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "emp_id")
  final int? empId;
  @override
  @JsonKey(name: "center_id")
  final int? centerId;
  @override
  @JsonKey(name: "schedule_start_time")
  final String? scheduleStartTime;
  @override
  @JsonKey(name: "schedule_end_time")
  final String? scheduleEndTime;
  @override
  @JsonKey(name: "shift_start_time")
  final String? shiftStartTime;
  @override
  @JsonKey(name: "shift_end_time")
  final String? shiftEndTime;
  @override
  @JsonKey(name: "is_block")
  final int? isBlock;
  @override
  @JsonKey(name: "appointment_date")
  final String? appointmentDate;
  @override
  @JsonKey(name: "shift_id")
  final int? shiftId;
  @override
  @JsonKey(name: "block_at")
  final String? blockAt;
  @override
  @JsonKey(name: "service_at")
  final String? serviceAt;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;

  @override
  String toString() {
    return 'EmployeeScheduled(id: $id, empId: $empId, centerId: $centerId, scheduleStartTime: $scheduleStartTime, scheduleEndTime: $scheduleEndTime, shiftStartTime: $shiftStartTime, shiftEndTime: $shiftEndTime, isBlock: $isBlock, appointmentDate: $appointmentDate, shiftId: $shiftId, blockAt: $blockAt, serviceAt: $serviceAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeScheduledImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.empId, empId) || other.empId == empId) &&
            (identical(other.centerId, centerId) ||
                other.centerId == centerId) &&
            (identical(other.scheduleStartTime, scheduleStartTime) ||
                other.scheduleStartTime == scheduleStartTime) &&
            (identical(other.scheduleEndTime, scheduleEndTime) ||
                other.scheduleEndTime == scheduleEndTime) &&
            (identical(other.shiftStartTime, shiftStartTime) ||
                other.shiftStartTime == shiftStartTime) &&
            (identical(other.shiftEndTime, shiftEndTime) ||
                other.shiftEndTime == shiftEndTime) &&
            (identical(other.isBlock, isBlock) || other.isBlock == isBlock) &&
            (identical(other.appointmentDate, appointmentDate) ||
                other.appointmentDate == appointmentDate) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.blockAt, blockAt) || other.blockAt == blockAt) &&
            (identical(other.serviceAt, serviceAt) ||
                other.serviceAt == serviceAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      empId,
      centerId,
      scheduleStartTime,
      scheduleEndTime,
      shiftStartTime,
      shiftEndTime,
      isBlock,
      appointmentDate,
      shiftId,
      blockAt,
      serviceAt,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeScheduledImplCopyWith<_$EmployeeScheduledImpl> get copyWith =>
      __$$EmployeeScheduledImplCopyWithImpl<_$EmployeeScheduledImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeScheduledImplToJson(
      this,
    );
  }
}

abstract class _EmployeeScheduled implements EmployeeScheduled {
  const factory _EmployeeScheduled(
          {@JsonKey(name: "id") final int? id,
          @JsonKey(name: "emp_id") final int? empId,
          @JsonKey(name: "center_id") final int? centerId,
          @JsonKey(name: "schedule_start_time") final String? scheduleStartTime,
          @JsonKey(name: "schedule_end_time") final String? scheduleEndTime,
          @JsonKey(name: "shift_start_time") final String? shiftStartTime,
          @JsonKey(name: "shift_end_time") final String? shiftEndTime,
          @JsonKey(name: "is_block") final int? isBlock,
          @JsonKey(name: "appointment_date") final String? appointmentDate,
          @JsonKey(name: "shift_id") final int? shiftId,
          @JsonKey(name: "block_at") final String? blockAt,
          @JsonKey(name: "service_at") final String? serviceAt,
          @JsonKey(name: "created_at") final String? createdAt,
          @JsonKey(name: "updated_at") final String? updatedAt}) =
      _$EmployeeScheduledImpl;

  factory _EmployeeScheduled.fromJson(Map<String, dynamic> json) =
      _$EmployeeScheduledImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "emp_id")
  int? get empId;
  @override
  @JsonKey(name: "center_id")
  int? get centerId;
  @override
  @JsonKey(name: "schedule_start_time")
  String? get scheduleStartTime;
  @override
  @JsonKey(name: "schedule_end_time")
  String? get scheduleEndTime;
  @override
  @JsonKey(name: "shift_start_time")
  String? get shiftStartTime;
  @override
  @JsonKey(name: "shift_end_time")
  String? get shiftEndTime;
  @override
  @JsonKey(name: "is_block")
  int? get isBlock;
  @override
  @JsonKey(name: "appointment_date")
  String? get appointmentDate;
  @override
  @JsonKey(name: "shift_id")
  int? get shiftId;
  @override
  @JsonKey(name: "block_at")
  String? get blockAt;
  @override
  @JsonKey(name: "service_at")
  String? get serviceAt;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeScheduledImplCopyWith<_$EmployeeScheduledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
