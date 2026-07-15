// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_schedule_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EmployeeScheduleResponseModel _$EmployeeScheduleResponseModelFromJson(
    Map<String, dynamic> json) {
  return _EmployeeScheduleResponseModel.fromJson(json);
}

/// @nodoc
mixin _$EmployeeScheduleResponseModel {
  @JsonKey(name: "employee_schedule")
  EmployeeScheduleData? get employeeSchedule =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeScheduleResponseModelCopyWith<EmployeeScheduleResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeScheduleResponseModelCopyWith<$Res> {
  factory $EmployeeScheduleResponseModelCopyWith(
          EmployeeScheduleResponseModel value,
          $Res Function(EmployeeScheduleResponseModel) then) =
      _$EmployeeScheduleResponseModelCopyWithImpl<$Res,
          EmployeeScheduleResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule")
      EmployeeScheduleData? employeeSchedule,
      @JsonKey(name: "code") int? code});

  $EmployeeScheduleDataCopyWith<$Res>? get employeeSchedule;
}

/// @nodoc
class _$EmployeeScheduleResponseModelCopyWithImpl<$Res,
        $Val extends EmployeeScheduleResponseModel>
    implements $EmployeeScheduleResponseModelCopyWith<$Res> {
  _$EmployeeScheduleResponseModelCopyWithImpl(this._value, this._then);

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
              as EmployeeScheduleData?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EmployeeScheduleDataCopyWith<$Res>? get employeeSchedule {
    if (_value.employeeSchedule == null) {
      return null;
    }

    return $EmployeeScheduleDataCopyWith<$Res>(_value.employeeSchedule!,
        (value) {
      return _then(_value.copyWith(employeeSchedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeeScheduleResponseModelImplCopyWith<$Res>
    implements $EmployeeScheduleResponseModelCopyWith<$Res> {
  factory _$$EmployeeScheduleResponseModelImplCopyWith(
          _$EmployeeScheduleResponseModelImpl value,
          $Res Function(_$EmployeeScheduleResponseModelImpl) then) =
      __$$EmployeeScheduleResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule")
      EmployeeScheduleData? employeeSchedule,
      @JsonKey(name: "code") int? code});

  @override
  $EmployeeScheduleDataCopyWith<$Res>? get employeeSchedule;
}

/// @nodoc
class __$$EmployeeScheduleResponseModelImplCopyWithImpl<$Res>
    extends _$EmployeeScheduleResponseModelCopyWithImpl<$Res,
        _$EmployeeScheduleResponseModelImpl>
    implements _$$EmployeeScheduleResponseModelImplCopyWith<$Res> {
  __$$EmployeeScheduleResponseModelImplCopyWithImpl(
      _$EmployeeScheduleResponseModelImpl _value,
      $Res Function(_$EmployeeScheduleResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeSchedule = freezed,
    Object? code = freezed,
  }) {
    return _then(_$EmployeeScheduleResponseModelImpl(
      employeeSchedule: freezed == employeeSchedule
          ? _value.employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as EmployeeScheduleData?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeScheduleResponseModelImpl
    implements _EmployeeScheduleResponseModel {
  const _$EmployeeScheduleResponseModelImpl(
      {@JsonKey(name: "employee_schedule") this.employeeSchedule,
      @JsonKey(name: "code") this.code});

  factory _$EmployeeScheduleResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EmployeeScheduleResponseModelImplFromJson(json);

  @override
  @JsonKey(name: "employee_schedule")
  final EmployeeScheduleData? employeeSchedule;
  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'EmployeeScheduleResponseModel(employeeSchedule: $employeeSchedule, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeScheduleResponseModelImpl &&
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
  _$$EmployeeScheduleResponseModelImplCopyWith<
          _$EmployeeScheduleResponseModelImpl>
      get copyWith => __$$EmployeeScheduleResponseModelImplCopyWithImpl<
          _$EmployeeScheduleResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeScheduleResponseModelImplToJson(
      this,
    );
  }
}

abstract class _EmployeeScheduleResponseModel
    implements EmployeeScheduleResponseModel {
  const factory _EmployeeScheduleResponseModel(
          {@JsonKey(name: "employee_schedule")
          final EmployeeScheduleData? employeeSchedule,
          @JsonKey(name: "code") final int? code}) =
      _$EmployeeScheduleResponseModelImpl;

  factory _EmployeeScheduleResponseModel.fromJson(Map<String, dynamic> json) =
      _$EmployeeScheduleResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "employee_schedule")
  EmployeeScheduleData? get employeeSchedule;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeScheduleResponseModelImplCopyWith<
          _$EmployeeScheduleResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EmployeeScheduleData _$EmployeeScheduleDataFromJson(Map<String, dynamic> json) {
  return _EmployeeScheduleData.fromJson(json);
}

/// @nodoc
mixin _$EmployeeScheduleData {
  @JsonKey(name: "employee_schedule")
  List<EmployeeScheduleElement?>? get employeeSchedule =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeScheduleDataCopyWith<EmployeeScheduleData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeScheduleDataCopyWith<$Res> {
  factory $EmployeeScheduleDataCopyWith(EmployeeScheduleData value,
          $Res Function(EmployeeScheduleData) then) =
      _$EmployeeScheduleDataCopyWithImpl<$Res, EmployeeScheduleData>;
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule")
      List<EmployeeScheduleElement?>? employeeSchedule});
}

/// @nodoc
class _$EmployeeScheduleDataCopyWithImpl<$Res,
        $Val extends EmployeeScheduleData>
    implements $EmployeeScheduleDataCopyWith<$Res> {
  _$EmployeeScheduleDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeSchedule = freezed,
  }) {
    return _then(_value.copyWith(
      employeeSchedule: freezed == employeeSchedule
          ? _value.employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduleElement?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeeScheduleDataImplCopyWith<$Res>
    implements $EmployeeScheduleDataCopyWith<$Res> {
  factory _$$EmployeeScheduleDataImplCopyWith(_$EmployeeScheduleDataImpl value,
          $Res Function(_$EmployeeScheduleDataImpl) then) =
      __$$EmployeeScheduleDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employee_schedule")
      List<EmployeeScheduleElement?>? employeeSchedule});
}

/// @nodoc
class __$$EmployeeScheduleDataImplCopyWithImpl<$Res>
    extends _$EmployeeScheduleDataCopyWithImpl<$Res, _$EmployeeScheduleDataImpl>
    implements _$$EmployeeScheduleDataImplCopyWith<$Res> {
  __$$EmployeeScheduleDataImplCopyWithImpl(_$EmployeeScheduleDataImpl _value,
      $Res Function(_$EmployeeScheduleDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeSchedule = freezed,
  }) {
    return _then(_$EmployeeScheduleDataImpl(
      employeeSchedule: freezed == employeeSchedule
          ? _value._employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduleElement?>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeScheduleDataImpl implements _EmployeeScheduleData {
  const _$EmployeeScheduleDataImpl(
      {@JsonKey(name: "employee_schedule")
      final List<EmployeeScheduleElement?>? employeeSchedule})
      : _employeeSchedule = employeeSchedule;

  factory _$EmployeeScheduleDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeScheduleDataImplFromJson(json);

  final List<EmployeeScheduleElement?>? _employeeSchedule;
  @override
  @JsonKey(name: "employee_schedule")
  List<EmployeeScheduleElement?>? get employeeSchedule {
    final value = _employeeSchedule;
    if (value == null) return null;
    if (_employeeSchedule is EqualUnmodifiableListView)
      return _employeeSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'EmployeeScheduleData(employeeSchedule: $employeeSchedule)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeScheduleDataImpl &&
            const DeepCollectionEquality()
                .equals(other._employeeSchedule, _employeeSchedule));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_employeeSchedule));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeScheduleDataImplCopyWith<_$EmployeeScheduleDataImpl>
      get copyWith =>
          __$$EmployeeScheduleDataImplCopyWithImpl<_$EmployeeScheduleDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeScheduleDataImplToJson(
      this,
    );
  }
}

abstract class _EmployeeScheduleData implements EmployeeScheduleData {
  const factory _EmployeeScheduleData(
          {@JsonKey(name: "employee_schedule")
          final List<EmployeeScheduleElement?>? employeeSchedule}) =
      _$EmployeeScheduleDataImpl;

  factory _EmployeeScheduleData.fromJson(Map<String, dynamic> json) =
      _$EmployeeScheduleDataImpl.fromJson;

  @override
  @JsonKey(name: "employee_schedule")
  List<EmployeeScheduleElement?>? get employeeSchedule;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeScheduleDataImplCopyWith<_$EmployeeScheduleDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EmployeeScheduleElement _$EmployeeScheduleElementFromJson(
    Map<String, dynamic> json) {
  return _EmployeeScheduleElement.fromJson(json);
}

/// @nodoc
mixin _$EmployeeScheduleElement {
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
  $EmployeeScheduleElementCopyWith<EmployeeScheduleElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeScheduleElementCopyWith<$Res> {
  factory $EmployeeScheduleElementCopyWith(EmployeeScheduleElement value,
          $Res Function(EmployeeScheduleElement) then) =
      _$EmployeeScheduleElementCopyWithImpl<$Res, EmployeeScheduleElement>;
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
class _$EmployeeScheduleElementCopyWithImpl<$Res,
        $Val extends EmployeeScheduleElement>
    implements $EmployeeScheduleElementCopyWith<$Res> {
  _$EmployeeScheduleElementCopyWithImpl(this._value, this._then);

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
abstract class _$$EmployeeScheduleElementImplCopyWith<$Res>
    implements $EmployeeScheduleElementCopyWith<$Res> {
  factory _$$EmployeeScheduleElementImplCopyWith(
          _$EmployeeScheduleElementImpl value,
          $Res Function(_$EmployeeScheduleElementImpl) then) =
      __$$EmployeeScheduleElementImplCopyWithImpl<$Res>;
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
class __$$EmployeeScheduleElementImplCopyWithImpl<$Res>
    extends _$EmployeeScheduleElementCopyWithImpl<$Res,
        _$EmployeeScheduleElementImpl>
    implements _$$EmployeeScheduleElementImplCopyWith<$Res> {
  __$$EmployeeScheduleElementImplCopyWithImpl(
      _$EmployeeScheduleElementImpl _value,
      $Res Function(_$EmployeeScheduleElementImpl) _then)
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
    return _then(_$EmployeeScheduleElementImpl(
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
class _$EmployeeScheduleElementImpl implements _EmployeeScheduleElement {
  const _$EmployeeScheduleElementImpl(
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

  factory _$EmployeeScheduleElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeScheduleElementImplFromJson(json);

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
    return 'EmployeeScheduleElement(id: $id, empId: $empId, centerId: $centerId, scheduleStartTime: $scheduleStartTime, scheduleEndTime: $scheduleEndTime, shiftStartTime: $shiftStartTime, shiftEndTime: $shiftEndTime, isBlock: $isBlock, appointmentDate: $appointmentDate, shiftId: $shiftId, blockAt: $blockAt, serviceAt: $serviceAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeScheduleElementImpl &&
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
  _$$EmployeeScheduleElementImplCopyWith<_$EmployeeScheduleElementImpl>
      get copyWith => __$$EmployeeScheduleElementImplCopyWithImpl<
          _$EmployeeScheduleElementImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeScheduleElementImplToJson(
      this,
    );
  }
}

abstract class _EmployeeScheduleElement implements EmployeeScheduleElement {
  const factory _EmployeeScheduleElement(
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
      _$EmployeeScheduleElementImpl;

  factory _EmployeeScheduleElement.fromJson(Map<String, dynamic> json) =
      _$EmployeeScheduleElementImpl.fromJson;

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
  _$$EmployeeScheduleElementImplCopyWith<_$EmployeeScheduleElementImpl>
      get copyWith => throw _privateConstructorUsedError;
}
