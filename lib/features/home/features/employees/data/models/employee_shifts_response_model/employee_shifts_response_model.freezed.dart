// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_shifts_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EmployeeShiftsResponseModel _$EmployeeShiftsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _EmployeeShiftsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$EmployeeShiftsResponseModel {
  @JsonKey(name: "center_shift")
  CenterShift? get centerShift => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeShiftsResponseModelCopyWith<EmployeeShiftsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeShiftsResponseModelCopyWith<$Res> {
  factory $EmployeeShiftsResponseModelCopyWith(
          EmployeeShiftsResponseModel value,
          $Res Function(EmployeeShiftsResponseModel) then) =
      _$EmployeeShiftsResponseModelCopyWithImpl<$Res,
          EmployeeShiftsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "center_shift") CenterShift? centerShift,
      @JsonKey(name: "code") int? code});

  $CenterShiftCopyWith<$Res>? get centerShift;
}

/// @nodoc
class _$EmployeeShiftsResponseModelCopyWithImpl<$Res,
        $Val extends EmployeeShiftsResponseModel>
    implements $EmployeeShiftsResponseModelCopyWith<$Res> {
  _$EmployeeShiftsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? centerShift = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      centerShift: freezed == centerShift
          ? _value.centerShift
          : centerShift // ignore: cast_nullable_to_non_nullable
              as CenterShift?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CenterShiftCopyWith<$Res>? get centerShift {
    if (_value.centerShift == null) {
      return null;
    }

    return $CenterShiftCopyWith<$Res>(_value.centerShift!, (value) {
      return _then(_value.copyWith(centerShift: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeeShiftsResponseModelImplCopyWith<$Res>
    implements $EmployeeShiftsResponseModelCopyWith<$Res> {
  factory _$$EmployeeShiftsResponseModelImplCopyWith(
          _$EmployeeShiftsResponseModelImpl value,
          $Res Function(_$EmployeeShiftsResponseModelImpl) then) =
      __$$EmployeeShiftsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "center_shift") CenterShift? centerShift,
      @JsonKey(name: "code") int? code});

  @override
  $CenterShiftCopyWith<$Res>? get centerShift;
}

/// @nodoc
class __$$EmployeeShiftsResponseModelImplCopyWithImpl<$Res>
    extends _$EmployeeShiftsResponseModelCopyWithImpl<$Res,
        _$EmployeeShiftsResponseModelImpl>
    implements _$$EmployeeShiftsResponseModelImplCopyWith<$Res> {
  __$$EmployeeShiftsResponseModelImplCopyWithImpl(
      _$EmployeeShiftsResponseModelImpl _value,
      $Res Function(_$EmployeeShiftsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? centerShift = freezed,
    Object? code = freezed,
  }) {
    return _then(_$EmployeeShiftsResponseModelImpl(
      centerShift: freezed == centerShift
          ? _value.centerShift
          : centerShift // ignore: cast_nullable_to_non_nullable
              as CenterShift?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeShiftsResponseModelImpl
    implements _EmployeeShiftsResponseModel {
  const _$EmployeeShiftsResponseModelImpl(
      {@JsonKey(name: "center_shift") this.centerShift,
      @JsonKey(name: "code") this.code});

  factory _$EmployeeShiftsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EmployeeShiftsResponseModelImplFromJson(json);

  @override
  @JsonKey(name: "center_shift")
  final CenterShift? centerShift;
  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'EmployeeShiftsResponseModel(centerShift: $centerShift, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeShiftsResponseModelImpl &&
            (identical(other.centerShift, centerShift) ||
                other.centerShift == centerShift) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, centerShift, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeShiftsResponseModelImplCopyWith<_$EmployeeShiftsResponseModelImpl>
      get copyWith => __$$EmployeeShiftsResponseModelImplCopyWithImpl<
          _$EmployeeShiftsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeShiftsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _EmployeeShiftsResponseModel
    implements EmployeeShiftsResponseModel {
  const factory _EmployeeShiftsResponseModel(
          {@JsonKey(name: "center_shift") final CenterShift? centerShift,
          @JsonKey(name: "code") final int? code}) =
      _$EmployeeShiftsResponseModelImpl;

  factory _EmployeeShiftsResponseModel.fromJson(Map<String, dynamic> json) =
      _$EmployeeShiftsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "center_shift")
  CenterShift? get centerShift;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeShiftsResponseModelImplCopyWith<_$EmployeeShiftsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CenterShift _$CenterShiftFromJson(Map<String, dynamic> json) {
  return _CenterShift.fromJson(json);
}

/// @nodoc
mixin _$CenterShift {
  @JsonKey(name: "shifts")
  List<Shift?>? get shifts => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CenterShiftCopyWith<CenterShift> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CenterShiftCopyWith<$Res> {
  factory $CenterShiftCopyWith(
          CenterShift value, $Res Function(CenterShift) then) =
      _$CenterShiftCopyWithImpl<$Res, CenterShift>;
  @useResult
  $Res call({@JsonKey(name: "shifts") List<Shift?>? shifts});
}

/// @nodoc
class _$CenterShiftCopyWithImpl<$Res, $Val extends CenterShift>
    implements $CenterShiftCopyWith<$Res> {
  _$CenterShiftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shifts = freezed,
  }) {
    return _then(_value.copyWith(
      shifts: freezed == shifts
          ? _value.shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as List<Shift?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CenterShiftImplCopyWith<$Res>
    implements $CenterShiftCopyWith<$Res> {
  factory _$$CenterShiftImplCopyWith(
          _$CenterShiftImpl value, $Res Function(_$CenterShiftImpl) then) =
      __$$CenterShiftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "shifts") List<Shift?>? shifts});
}

/// @nodoc
class __$$CenterShiftImplCopyWithImpl<$Res>
    extends _$CenterShiftCopyWithImpl<$Res, _$CenterShiftImpl>
    implements _$$CenterShiftImplCopyWith<$Res> {
  __$$CenterShiftImplCopyWithImpl(
      _$CenterShiftImpl _value, $Res Function(_$CenterShiftImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shifts = freezed,
  }) {
    return _then(_$CenterShiftImpl(
      shifts: freezed == shifts
          ? _value._shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as List<Shift?>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CenterShiftImpl implements _CenterShift {
  const _$CenterShiftImpl({@JsonKey(name: "shifts") final List<Shift?>? shifts})
      : _shifts = shifts;

  factory _$CenterShiftImpl.fromJson(Map<String, dynamic> json) =>
      _$$CenterShiftImplFromJson(json);

  final List<Shift?>? _shifts;
  @override
  @JsonKey(name: "shifts")
  List<Shift?>? get shifts {
    final value = _shifts;
    if (value == null) return null;
    if (_shifts is EqualUnmodifiableListView) return _shifts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CenterShift(shifts: $shifts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CenterShiftImpl &&
            const DeepCollectionEquality().equals(other._shifts, _shifts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_shifts));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CenterShiftImplCopyWith<_$CenterShiftImpl> get copyWith =>
      __$$CenterShiftImplCopyWithImpl<_$CenterShiftImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CenterShiftImplToJson(
      this,
    );
  }
}

abstract class _CenterShift implements CenterShift {
  const factory _CenterShift(
          {@JsonKey(name: "shifts") final List<Shift?>? shifts}) =
      _$CenterShiftImpl;

  factory _CenterShift.fromJson(Map<String, dynamic> json) =
      _$CenterShiftImpl.fromJson;

  @override
  @JsonKey(name: "shifts")
  List<Shift?>? get shifts;
  @override
  @JsonKey(ignore: true)
  _$$CenterShiftImplCopyWith<_$CenterShiftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Shift _$ShiftFromJson(Map<String, dynamic> json) {
  return _Shift.fromJson(json);
}

/// @nodoc
mixin _$Shift {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "start_hour")
  String? get startHour => throw _privateConstructorUsedError;
  @JsonKey(name: "end_hour")
  String? get endHour => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "pivot")
  Pivot? get pivot => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShiftCopyWith<Shift> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftCopyWith<$Res> {
  factory $ShiftCopyWith(Shift value, $Res Function(Shift) then) =
      _$ShiftCopyWithImpl<$Res, Shift>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "start_hour") String? startHour,
      @JsonKey(name: "end_hour") String? endHour,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "pivot") Pivot? pivot});

  $PivotCopyWith<$Res>? get pivot;
}

/// @nodoc
class _$ShiftCopyWithImpl<$Res, $Val extends Shift>
    implements $ShiftCopyWith<$Res> {
  _$ShiftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? startHour = freezed,
    Object? endHour = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? pivot = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      startHour: freezed == startHour
          ? _value.startHour
          : startHour // ignore: cast_nullable_to_non_nullable
              as String?,
      endHour: freezed == endHour
          ? _value.endHour
          : endHour // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      pivot: freezed == pivot
          ? _value.pivot
          : pivot // ignore: cast_nullable_to_non_nullable
              as Pivot?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PivotCopyWith<$Res>? get pivot {
    if (_value.pivot == null) {
      return null;
    }

    return $PivotCopyWith<$Res>(_value.pivot!, (value) {
      return _then(_value.copyWith(pivot: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ShiftImplCopyWith<$Res> implements $ShiftCopyWith<$Res> {
  factory _$$ShiftImplCopyWith(
          _$ShiftImpl value, $Res Function(_$ShiftImpl) then) =
      __$$ShiftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "start_hour") String? startHour,
      @JsonKey(name: "end_hour") String? endHour,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      @JsonKey(name: "pivot") Pivot? pivot});

  @override
  $PivotCopyWith<$Res>? get pivot;
}

/// @nodoc
class __$$ShiftImplCopyWithImpl<$Res>
    extends _$ShiftCopyWithImpl<$Res, _$ShiftImpl>
    implements _$$ShiftImplCopyWith<$Res> {
  __$$ShiftImplCopyWithImpl(
      _$ShiftImpl _value, $Res Function(_$ShiftImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? startHour = freezed,
    Object? endHour = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? pivot = freezed,
  }) {
    return _then(_$ShiftImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      startHour: freezed == startHour
          ? _value.startHour
          : startHour // ignore: cast_nullable_to_non_nullable
              as String?,
      endHour: freezed == endHour
          ? _value.endHour
          : endHour // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      pivot: freezed == pivot
          ? _value.pivot
          : pivot // ignore: cast_nullable_to_non_nullable
              as Pivot?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShiftImpl implements _Shift {
  const _$ShiftImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "start_hour") this.startHour,
      @JsonKey(name: "end_hour") this.endHour,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "updated_at") this.updatedAt,
      @JsonKey(name: "pivot") this.pivot});

  factory _$ShiftImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "start_hour")
  final String? startHour;
  @override
  @JsonKey(name: "end_hour")
  final String? endHour;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;
  @override
  @JsonKey(name: "pivot")
  final Pivot? pivot;

  @override
  String toString() {
    return 'Shift(id: $id, startHour: $startHour, endHour: $endHour, createdAt: $createdAt, updatedAt: $updatedAt, pivot: $pivot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShiftImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.startHour, startHour) ||
                other.startHour == startHour) &&
            (identical(other.endHour, endHour) || other.endHour == endHour) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.pivot, pivot) || other.pivot == pivot));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, startHour, endHour, createdAt, updatedAt, pivot);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftImplCopyWith<_$ShiftImpl> get copyWith =>
      __$$ShiftImplCopyWithImpl<_$ShiftImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftImplToJson(
      this,
    );
  }
}

abstract class _Shift implements Shift {
  const factory _Shift(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "start_hour") final String? startHour,
      @JsonKey(name: "end_hour") final String? endHour,
      @JsonKey(name: "created_at") final String? createdAt,
      @JsonKey(name: "updated_at") final String? updatedAt,
      @JsonKey(name: "pivot") final Pivot? pivot}) = _$ShiftImpl;

  factory _Shift.fromJson(Map<String, dynamic> json) = _$ShiftImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "start_hour")
  String? get startHour;
  @override
  @JsonKey(name: "end_hour")
  String? get endHour;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  @JsonKey(name: "pivot")
  Pivot? get pivot;
  @override
  @JsonKey(ignore: true)
  _$$ShiftImplCopyWith<_$ShiftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Pivot _$PivotFromJson(Map<String, dynamic> json) {
  return _Pivot.fromJson(json);
}

/// @nodoc
mixin _$Pivot {
  @JsonKey(name: "center_id")
  int? get centerId => throw _privateConstructorUsedError;
  @JsonKey(name: "shift_id")
  int? get shiftId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PivotCopyWith<Pivot> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PivotCopyWith<$Res> {
  factory $PivotCopyWith(Pivot value, $Res Function(Pivot) then) =
      _$PivotCopyWithImpl<$Res, Pivot>;
  @useResult
  $Res call(
      {@JsonKey(name: "center_id") int? centerId,
      @JsonKey(name: "shift_id") int? shiftId});
}

/// @nodoc
class _$PivotCopyWithImpl<$Res, $Val extends Pivot>
    implements $PivotCopyWith<$Res> {
  _$PivotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? centerId = freezed,
    Object? shiftId = freezed,
  }) {
    return _then(_value.copyWith(
      centerId: freezed == centerId
          ? _value.centerId
          : centerId // ignore: cast_nullable_to_non_nullable
              as int?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PivotImplCopyWith<$Res> implements $PivotCopyWith<$Res> {
  factory _$$PivotImplCopyWith(
          _$PivotImpl value, $Res Function(_$PivotImpl) then) =
      __$$PivotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "center_id") int? centerId,
      @JsonKey(name: "shift_id") int? shiftId});
}

/// @nodoc
class __$$PivotImplCopyWithImpl<$Res>
    extends _$PivotCopyWithImpl<$Res, _$PivotImpl>
    implements _$$PivotImplCopyWith<$Res> {
  __$$PivotImplCopyWithImpl(
      _$PivotImpl _value, $Res Function(_$PivotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? centerId = freezed,
    Object? shiftId = freezed,
  }) {
    return _then(_$PivotImpl(
      centerId: freezed == centerId
          ? _value.centerId
          : centerId // ignore: cast_nullable_to_non_nullable
              as int?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PivotImpl implements _Pivot {
  const _$PivotImpl(
      {@JsonKey(name: "center_id") this.centerId,
      @JsonKey(name: "shift_id") this.shiftId});

  factory _$PivotImpl.fromJson(Map<String, dynamic> json) =>
      _$$PivotImplFromJson(json);

  @override
  @JsonKey(name: "center_id")
  final int? centerId;
  @override
  @JsonKey(name: "shift_id")
  final int? shiftId;

  @override
  String toString() {
    return 'Pivot(centerId: $centerId, shiftId: $shiftId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PivotImpl &&
            (identical(other.centerId, centerId) ||
                other.centerId == centerId) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, centerId, shiftId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PivotImplCopyWith<_$PivotImpl> get copyWith =>
      __$$PivotImplCopyWithImpl<_$PivotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PivotImplToJson(
      this,
    );
  }
}

abstract class _Pivot implements Pivot {
  const factory _Pivot(
      {@JsonKey(name: "center_id") final int? centerId,
      @JsonKey(name: "shift_id") final int? shiftId}) = _$PivotImpl;

  factory _Pivot.fromJson(Map<String, dynamic> json) = _$PivotImpl.fromJson;

  @override
  @JsonKey(name: "center_id")
  int? get centerId;
  @override
  @JsonKey(name: "shift_id")
  int? get shiftId;
  @override
  @JsonKey(ignore: true)
  _$$PivotImplCopyWith<_$PivotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
