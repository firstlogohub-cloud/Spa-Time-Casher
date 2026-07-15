// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomeDataModel _$HomeDataModelFromJson(Map<String, dynamic> json) {
  return _HomeDataModel.fromJson(json);
}

/// @nodoc
mixin _$HomeDataModel {
  @JsonKey(name: "employees")
  Employees? get employees => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HomeDataModelCopyWith<HomeDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDataModelCopyWith<$Res> {
  factory $HomeDataModelCopyWith(
          HomeDataModel value, $Res Function(HomeDataModel) then) =
      _$HomeDataModelCopyWithImpl<$Res, HomeDataModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "employees") Employees? employees,
      @JsonKey(name: "code") int? code});

  $EmployeesCopyWith<$Res>? get employees;
}

/// @nodoc
class _$HomeDataModelCopyWithImpl<$Res, $Val extends HomeDataModel>
    implements $HomeDataModelCopyWith<$Res> {
  _$HomeDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employees = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      employees: freezed == employees
          ? _value.employees
          : employees // ignore: cast_nullable_to_non_nullable
              as Employees?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EmployeesCopyWith<$Res>? get employees {
    if (_value.employees == null) {
      return null;
    }

    return $EmployeesCopyWith<$Res>(_value.employees!, (value) {
      return _then(_value.copyWith(employees: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeDataModelImplCopyWith<$Res>
    implements $HomeDataModelCopyWith<$Res> {
  factory _$$HomeDataModelImplCopyWith(
          _$HomeDataModelImpl value, $Res Function(_$HomeDataModelImpl) then) =
      __$$HomeDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employees") Employees? employees,
      @JsonKey(name: "code") int? code});

  @override
  $EmployeesCopyWith<$Res>? get employees;
}

/// @nodoc
class __$$HomeDataModelImplCopyWithImpl<$Res>
    extends _$HomeDataModelCopyWithImpl<$Res, _$HomeDataModelImpl>
    implements _$$HomeDataModelImplCopyWith<$Res> {
  __$$HomeDataModelImplCopyWithImpl(
      _$HomeDataModelImpl _value, $Res Function(_$HomeDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employees = freezed,
    Object? code = freezed,
  }) {
    return _then(_$HomeDataModelImpl(
      employees: freezed == employees
          ? _value.employees
          : employees // ignore: cast_nullable_to_non_nullable
              as Employees?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeDataModelImpl implements _HomeDataModel {
  const _$HomeDataModelImpl(
      {@JsonKey(name: "employees") this.employees,
      @JsonKey(name: "code") this.code});

  factory _$HomeDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeDataModelImplFromJson(json);

  @override
  @JsonKey(name: "employees")
  final Employees? employees;
  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'HomeDataModel(employees: $employees, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDataModelImpl &&
            (identical(other.employees, employees) ||
                other.employees == employees) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, employees, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeDataModelImplCopyWith<_$HomeDataModelImpl> get copyWith =>
      __$$HomeDataModelImplCopyWithImpl<_$HomeDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeDataModelImplToJson(
      this,
    );
  }
}

abstract class _HomeDataModel implements HomeDataModel {
  const factory _HomeDataModel(
      {@JsonKey(name: "employees") final Employees? employees,
      @JsonKey(name: "code") final int? code}) = _$HomeDataModelImpl;

  factory _HomeDataModel.fromJson(Map<String, dynamic> json) =
      _$HomeDataModelImpl.fromJson;

  @override
  @JsonKey(name: "employees")
  Employees? get employees;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$HomeDataModelImplCopyWith<_$HomeDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Employees _$EmployeesFromJson(Map<String, dynamic> json) {
  return _Employees.fromJson(json);
}

/// @nodoc
mixin _$Employees {
  @JsonKey(name: "employees")
  List<EmployeesData?>? get employees => throw _privateConstructorUsedError;
  @JsonKey(name: "center")
  List<CenterData?>? get center => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeesCopyWith<Employees> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesCopyWith<$Res> {
  factory $EmployeesCopyWith(Employees value, $Res Function(Employees) then) =
      _$EmployeesCopyWithImpl<$Res, Employees>;
  @useResult
  $Res call(
      {@JsonKey(name: "employees") List<EmployeesData?>? employees,
      @JsonKey(name: "center") List<CenterData?>? center});
}

/// @nodoc
class _$EmployeesCopyWithImpl<$Res, $Val extends Employees>
    implements $EmployeesCopyWith<$Res> {
  _$EmployeesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employees = freezed,
    Object? center = freezed,
  }) {
    return _then(_value.copyWith(
      employees: freezed == employees
          ? _value.employees
          : employees // ignore: cast_nullable_to_non_nullable
              as List<EmployeesData?>?,
      center: freezed == center
          ? _value.center
          : center // ignore: cast_nullable_to_non_nullable
              as List<CenterData?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeesImplCopyWith<$Res>
    implements $EmployeesCopyWith<$Res> {
  factory _$$EmployeesImplCopyWith(
          _$EmployeesImpl value, $Res Function(_$EmployeesImpl) then) =
      __$$EmployeesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "employees") List<EmployeesData?>? employees,
      @JsonKey(name: "center") List<CenterData?>? center});
}

/// @nodoc
class __$$EmployeesImplCopyWithImpl<$Res>
    extends _$EmployeesCopyWithImpl<$Res, _$EmployeesImpl>
    implements _$$EmployeesImplCopyWith<$Res> {
  __$$EmployeesImplCopyWithImpl(
      _$EmployeesImpl _value, $Res Function(_$EmployeesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employees = freezed,
    Object? center = freezed,
  }) {
    return _then(_$EmployeesImpl(
      employees: freezed == employees
          ? _value._employees
          : employees // ignore: cast_nullable_to_non_nullable
              as List<EmployeesData?>?,
      center: freezed == center
          ? _value._center
          : center // ignore: cast_nullable_to_non_nullable
              as List<CenterData?>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeesImpl implements _Employees {
  const _$EmployeesImpl(
      {@JsonKey(name: "employees") final List<EmployeesData?>? employees,
      @JsonKey(name: "center") final List<CenterData?>? center})
      : _employees = employees,
        _center = center;

  factory _$EmployeesImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeesImplFromJson(json);

  final List<EmployeesData?>? _employees;
  @override
  @JsonKey(name: "employees")
  List<EmployeesData?>? get employees {
    final value = _employees;
    if (value == null) return null;
    if (_employees is EqualUnmodifiableListView) return _employees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CenterData?>? _center;
  @override
  @JsonKey(name: "center")
  List<CenterData?>? get center {
    final value = _center;
    if (value == null) return null;
    if (_center is EqualUnmodifiableListView) return _center;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Employees(employees: $employees, center: $center)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeesImpl &&
            const DeepCollectionEquality()
                .equals(other._employees, _employees) &&
            const DeepCollectionEquality().equals(other._center, _center));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_employees),
      const DeepCollectionEquality().hash(_center));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeesImplCopyWith<_$EmployeesImpl> get copyWith =>
      __$$EmployeesImplCopyWithImpl<_$EmployeesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeesImplToJson(
      this,
    );
  }
}

abstract class _Employees implements Employees {
  const factory _Employees(
          {@JsonKey(name: "employees") final List<EmployeesData?>? employees,
          @JsonKey(name: "center") final List<CenterData?>? center}) =
      _$EmployeesImpl;

  factory _Employees.fromJson(Map<String, dynamic> json) =
      _$EmployeesImpl.fromJson;

  @override
  @JsonKey(name: "employees")
  List<EmployeesData?>? get employees;
  @override
  @JsonKey(name: "center")
  List<CenterData?>? get center;
  @override
  @JsonKey(ignore: true)
  _$$EmployeesImplCopyWith<_$EmployeesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CenterData _$CenterDataFromJson(Map<String, dynamic> json) {
  return _CenterData.fromJson(json);
}

/// @nodoc
mixin _$CenterData {
  @JsonKey(name: "is_online")
  int? get isOnline => throw _privateConstructorUsedError;
  @JsonKey(name: "logo")
  String? get logo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CenterDataCopyWith<CenterData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CenterDataCopyWith<$Res> {
  factory $CenterDataCopyWith(
          CenterData value, $Res Function(CenterData) then) =
      _$CenterDataCopyWithImpl<$Res, CenterData>;
  @useResult
  $Res call(
      {@JsonKey(name: "is_online") int? isOnline,
      @JsonKey(name: "logo") String? logo});
}

/// @nodoc
class _$CenterDataCopyWithImpl<$Res, $Val extends CenterData>
    implements $CenterDataCopyWith<$Res> {
  _$CenterDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnline = freezed,
    Object? logo = freezed,
  }) {
    return _then(_value.copyWith(
      isOnline: freezed == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as int?,
      logo: freezed == logo
          ? _value.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CenterDataImplCopyWith<$Res>
    implements $CenterDataCopyWith<$Res> {
  factory _$$CenterDataImplCopyWith(
          _$CenterDataImpl value, $Res Function(_$CenterDataImpl) then) =
      __$$CenterDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "is_online") int? isOnline,
      @JsonKey(name: "logo") String? logo});
}

/// @nodoc
class __$$CenterDataImplCopyWithImpl<$Res>
    extends _$CenterDataCopyWithImpl<$Res, _$CenterDataImpl>
    implements _$$CenterDataImplCopyWith<$Res> {
  __$$CenterDataImplCopyWithImpl(
      _$CenterDataImpl _value, $Res Function(_$CenterDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnline = freezed,
    Object? logo = freezed,
  }) {
    return _then(_$CenterDataImpl(
      isOnline: freezed == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as int?,
      logo: freezed == logo
          ? _value.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CenterDataImpl implements _CenterData {
  const _$CenterDataImpl(
      {@JsonKey(name: "is_online") this.isOnline,
      @JsonKey(name: "logo") this.logo});

  factory _$CenterDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CenterDataImplFromJson(json);

  @override
  @JsonKey(name: "is_online")
  final int? isOnline;
  @override
  @JsonKey(name: "logo")
  final String? logo;

  @override
  String toString() {
    return 'CenterData(isOnline: $isOnline, logo: $logo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CenterDataImpl &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, isOnline, logo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CenterDataImplCopyWith<_$CenterDataImpl> get copyWith =>
      __$$CenterDataImplCopyWithImpl<_$CenterDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CenterDataImplToJson(
      this,
    );
  }
}

abstract class _CenterData implements CenterData {
  const factory _CenterData(
      {@JsonKey(name: "is_online") final int? isOnline,
      @JsonKey(name: "logo") final String? logo}) = _$CenterDataImpl;

  factory _CenterData.fromJson(Map<String, dynamic> json) =
      _$CenterDataImpl.fromJson;

  @override
  @JsonKey(name: "is_online")
  int? get isOnline;
  @override
  @JsonKey(name: "logo")
  String? get logo;
  @override
  @JsonKey(ignore: true)
  _$$CenterDataImplCopyWith<_$CenterDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeesData _$EmployeesDataFromJson(Map<String, dynamic> json) {
  return _EmployeesData.fromJson(json);
}

/// @nodoc
mixin _$EmployeesData {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "shift_id")
  int? get shiftId => throw _privateConstructorUsedError;
  @JsonKey(name: "employees")
  List<EmployeeData?>? get employee => throw _privateConstructorUsedError;
  @JsonKey(name: "shifts")
  Shifts? get shifts => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeesDataCopyWith<EmployeesData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesDataCopyWith<$Res> {
  factory $EmployeesDataCopyWith(
          EmployeesData value, $Res Function(EmployeesData) then) =
      _$EmployeesDataCopyWithImpl<$Res, EmployeesData>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "shift_id") int? shiftId,
      @JsonKey(name: "employees") List<EmployeeData?>? employee,
      @JsonKey(name: "shifts") Shifts? shifts});

  $ShiftsCopyWith<$Res>? get shifts;
}

/// @nodoc
class _$EmployeesDataCopyWithImpl<$Res, $Val extends EmployeesData>
    implements $EmployeesDataCopyWith<$Res> {
  _$EmployeesDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? shiftId = freezed,
    Object? employee = freezed,
    Object? shifts = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      employee: freezed == employee
          ? _value.employee
          : employee // ignore: cast_nullable_to_non_nullable
              as List<EmployeeData?>?,
      shifts: freezed == shifts
          ? _value.shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as Shifts?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ShiftsCopyWith<$Res>? get shifts {
    if (_value.shifts == null) {
      return null;
    }

    return $ShiftsCopyWith<$Res>(_value.shifts!, (value) {
      return _then(_value.copyWith(shifts: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeesDataImplCopyWith<$Res>
    implements $EmployeesDataCopyWith<$Res> {
  factory _$$EmployeesDataImplCopyWith(
          _$EmployeesDataImpl value, $Res Function(_$EmployeesDataImpl) then) =
      __$$EmployeesDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "shift_id") int? shiftId,
      @JsonKey(name: "employees") List<EmployeeData?>? employee,
      @JsonKey(name: "shifts") Shifts? shifts});

  @override
  $ShiftsCopyWith<$Res>? get shifts;
}

/// @nodoc
class __$$EmployeesDataImplCopyWithImpl<$Res>
    extends _$EmployeesDataCopyWithImpl<$Res, _$EmployeesDataImpl>
    implements _$$EmployeesDataImplCopyWith<$Res> {
  __$$EmployeesDataImplCopyWithImpl(
      _$EmployeesDataImpl _value, $Res Function(_$EmployeesDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? shiftId = freezed,
    Object? employee = freezed,
    Object? shifts = freezed,
  }) {
    return _then(_$EmployeesDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      employee: freezed == employee
          ? _value._employee
          : employee // ignore: cast_nullable_to_non_nullable
              as List<EmployeeData?>?,
      shifts: freezed == shifts
          ? _value.shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as Shifts?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeesDataImpl implements _EmployeesData {
  const _$EmployeesDataImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "shift_id") this.shiftId,
      @JsonKey(name: "employees") final List<EmployeeData?>? employee,
      @JsonKey(name: "shifts") this.shifts})
      : _employee = employee;

  factory _$EmployeesDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeesDataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "shift_id")
  final int? shiftId;
  final List<EmployeeData?>? _employee;
  @override
  @JsonKey(name: "employees")
  List<EmployeeData?>? get employee {
    final value = _employee;
    if (value == null) return null;
    if (_employee is EqualUnmodifiableListView) return _employee;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "shifts")
  final Shifts? shifts;

  @override
  String toString() {
    return 'EmployeesData(id: $id, shiftId: $shiftId, employee: $employee, shifts: $shifts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeesDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            const DeepCollectionEquality().equals(other._employee, _employee) &&
            (identical(other.shifts, shifts) || other.shifts == shifts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, shiftId,
      const DeepCollectionEquality().hash(_employee), shifts);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeesDataImplCopyWith<_$EmployeesDataImpl> get copyWith =>
      __$$EmployeesDataImplCopyWithImpl<_$EmployeesDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeesDataImplToJson(
      this,
    );
  }
}

abstract class _EmployeesData implements EmployeesData {
  const factory _EmployeesData(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "shift_id") final int? shiftId,
      @JsonKey(name: "employees") final List<EmployeeData?>? employee,
      @JsonKey(name: "shifts") final Shifts? shifts}) = _$EmployeesDataImpl;

  factory _EmployeesData.fromJson(Map<String, dynamic> json) =
      _$EmployeesDataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "shift_id")
  int? get shiftId;
  @override
  @JsonKey(name: "employees")
  List<EmployeeData?>? get employee;
  @override
  @JsonKey(name: "shifts")
  Shifts? get shifts;
  @override
  @JsonKey(ignore: true)
  _$$EmployeesDataImplCopyWith<_$EmployeesDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EmployeeData _$EmployeeDataFromJson(Map<String, dynamic> json) {
  return _EmployeeData.fromJson(json);
}

/// @nodoc
mixin _$EmployeeData {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  LocalizationModel? get name => throw _privateConstructorUsedError;
  @JsonKey(name: "photo")
  String? get photo => throw _privateConstructorUsedError;
  @JsonKey(name: "gender")
  String? get gender => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: "center_shift_id")
  int? get centerShiftId => throw _privateConstructorUsedError;
  @JsonKey(name: "photo_url")
  String? get photoUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeDataCopyWith<EmployeeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeDataCopyWith<$Res> {
  factory $EmployeeDataCopyWith(
          EmployeeData value, $Res Function(EmployeeData) then) =
      _$EmployeeDataCopyWithImpl<$Res, EmployeeData>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name,
      @JsonKey(name: "photo") String? photo,
      @JsonKey(name: "gender") String? gender,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "center_shift_id") int? centerShiftId,
      @JsonKey(name: "photo_url") String? photoUrl});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$EmployeeDataCopyWithImpl<$Res, $Val extends EmployeeData>
    implements $EmployeeDataCopyWith<$Res> {
  _$EmployeeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? gender = freezed,
    Object? status = freezed,
    Object? centerShiftId = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      centerShiftId: freezed == centerShiftId
          ? _value.centerShiftId
          : centerShiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeeDataImplCopyWith<$Res>
    implements $EmployeeDataCopyWith<$Res> {
  factory _$$EmployeeDataImplCopyWith(
          _$EmployeeDataImpl value, $Res Function(_$EmployeeDataImpl) then) =
      __$$EmployeeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name,
      @JsonKey(name: "photo") String? photo,
      @JsonKey(name: "gender") String? gender,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "center_shift_id") int? centerShiftId,
      @JsonKey(name: "photo_url") String? photoUrl});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$EmployeeDataImplCopyWithImpl<$Res>
    extends _$EmployeeDataCopyWithImpl<$Res, _$EmployeeDataImpl>
    implements _$$EmployeeDataImplCopyWith<$Res> {
  __$$EmployeeDataImplCopyWithImpl(
      _$EmployeeDataImpl _value, $Res Function(_$EmployeeDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? gender = freezed,
    Object? status = freezed,
    Object? centerShiftId = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_$EmployeeDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      centerShiftId: freezed == centerShiftId
          ? _value.centerShiftId
          : centerShiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeDataImpl implements _EmployeeData {
  const _$EmployeeDataImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "photo") this.photo,
      @JsonKey(name: "gender") this.gender,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "center_shift_id") this.centerShiftId,
      @JsonKey(name: "photo_url") this.photoUrl});

  factory _$EmployeeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeDataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "name")
  final LocalizationModel? name;
  @override
  @JsonKey(name: "photo")
  final String? photo;
  @override
  @JsonKey(name: "gender")
  final String? gender;
  @override
  @JsonKey(name: "status")
  final int? status;
  @override
  @JsonKey(name: "center_shift_id")
  final int? centerShiftId;
  @override
  @JsonKey(name: "photo_url")
  final String? photoUrl;

  @override
  String toString() {
    return 'EmployeeData(id: $id, name: $name, photo: $photo, gender: $gender, status: $status, centerShiftId: $centerShiftId, photoUrl: $photoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.centerShiftId, centerShiftId) ||
                other.centerShiftId == centerShiftId) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, photo, gender, status, centerShiftId, photoUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeDataImplCopyWith<_$EmployeeDataImpl> get copyWith =>
      __$$EmployeeDataImplCopyWithImpl<_$EmployeeDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeDataImplToJson(
      this,
    );
  }
}

abstract class _EmployeeData implements EmployeeData {
  const factory _EmployeeData(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "name") final LocalizationModel? name,
      @JsonKey(name: "photo") final String? photo,
      @JsonKey(name: "gender") final String? gender,
      @JsonKey(name: "status") final int? status,
      @JsonKey(name: "center_shift_id") final int? centerShiftId,
      @JsonKey(name: "photo_url") final String? photoUrl}) = _$EmployeeDataImpl;

  factory _EmployeeData.fromJson(Map<String, dynamic> json) =
      _$EmployeeDataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "name")
  LocalizationModel? get name;
  @override
  @JsonKey(name: "photo")
  String? get photo;
  @override
  @JsonKey(name: "gender")
  String? get gender;
  @override
  @JsonKey(name: "status")
  int? get status;
  @override
  @JsonKey(name: "center_shift_id")
  int? get centerShiftId;
  @override
  @JsonKey(name: "photo_url")
  String? get photoUrl;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeDataImplCopyWith<_$EmployeeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Shifts _$ShiftsFromJson(Map<String, dynamic> json) {
  return _Shifts.fromJson(json);
}

/// @nodoc
mixin _$Shifts {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "start_hour")
  String? get startHour => throw _privateConstructorUsedError;
  @JsonKey(name: "end_hour")
  String? get endHour => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShiftsCopyWith<Shifts> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftsCopyWith<$Res> {
  factory $ShiftsCopyWith(Shifts value, $Res Function(Shifts) then) =
      _$ShiftsCopyWithImpl<$Res, Shifts>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "start_hour") String? startHour,
      @JsonKey(name: "end_hour") String? endHour});
}

/// @nodoc
class _$ShiftsCopyWithImpl<$Res, $Val extends Shifts>
    implements $ShiftsCopyWith<$Res> {
  _$ShiftsCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShiftsImplCopyWith<$Res> implements $ShiftsCopyWith<$Res> {
  factory _$$ShiftsImplCopyWith(
          _$ShiftsImpl value, $Res Function(_$ShiftsImpl) then) =
      __$$ShiftsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "start_hour") String? startHour,
      @JsonKey(name: "end_hour") String? endHour});
}

/// @nodoc
class __$$ShiftsImplCopyWithImpl<$Res>
    extends _$ShiftsCopyWithImpl<$Res, _$ShiftsImpl>
    implements _$$ShiftsImplCopyWith<$Res> {
  __$$ShiftsImplCopyWithImpl(
      _$ShiftsImpl _value, $Res Function(_$ShiftsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? startHour = freezed,
    Object? endHour = freezed,
  }) {
    return _then(_$ShiftsImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShiftsImpl implements _Shifts {
  const _$ShiftsImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "start_hour") this.startHour,
      @JsonKey(name: "end_hour") this.endHour});

  factory _$ShiftsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftsImplFromJson(json);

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
  String toString() {
    return 'Shifts(id: $id, startHour: $startHour, endHour: $endHour)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShiftsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.startHour, startHour) ||
                other.startHour == startHour) &&
            (identical(other.endHour, endHour) || other.endHour == endHour));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, startHour, endHour);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftsImplCopyWith<_$ShiftsImpl> get copyWith =>
      __$$ShiftsImplCopyWithImpl<_$ShiftsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftsImplToJson(
      this,
    );
  }
}

abstract class _Shifts implements Shifts {
  const factory _Shifts(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "start_hour") final String? startHour,
      @JsonKey(name: "end_hour") final String? endHour}) = _$ShiftsImpl;

  factory _Shifts.fromJson(Map<String, dynamic> json) = _$ShiftsImpl.fromJson;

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
  @JsonKey(ignore: true)
  _$$ShiftsImplCopyWith<_$ShiftsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
