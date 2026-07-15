// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EmployeesState {
  NetworkState get status => throw _privateConstructorUsedError;
  NetworkState get employeeShiftsStatus => throw _privateConstructorUsedError;
  NetworkState get bookTimeStatus => throw _privateConstructorUsedError;
  NetworkState get employeeScheduleStatus => throw _privateConstructorUsedError;
  List<TimeScheduleModel> get slots => throw _privateConstructorUsedError;
  List<EmployeeScheduleElement?> get employeeSchedule =>
      throw _privateConstructorUsedError;
  int get employeeStatus => throw _privateConstructorUsedError;
  List<CustomEmployeeShiftsModel?>? get employeeShifts =>
      throw _privateConstructorUsedError;
  CustomEmployeeShiftsModel? get selectedShift =>
      throw _privateConstructorUsedError;
  TimeScheduleModel? get selectedTime => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EmployeesStateCopyWith<EmployeesState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesStateCopyWith<$Res> {
  factory $EmployeesStateCopyWith(
          EmployeesState value, $Res Function(EmployeesState) then) =
      _$EmployeesStateCopyWithImpl<$Res, EmployeesState>;
  @useResult
  $Res call(
      {NetworkState status,
      NetworkState employeeShiftsStatus,
      NetworkState bookTimeStatus,
      NetworkState employeeScheduleStatus,
      List<TimeScheduleModel> slots,
      List<EmployeeScheduleElement?> employeeSchedule,
      int employeeStatus,
      List<CustomEmployeeShiftsModel?>? employeeShifts,
      CustomEmployeeShiftsModel? selectedShift,
      TimeScheduleModel? selectedTime,
      String? errorMessage});
}

/// @nodoc
class _$EmployeesStateCopyWithImpl<$Res, $Val extends EmployeesState>
    implements $EmployeesStateCopyWith<$Res> {
  _$EmployeesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? employeeShiftsStatus = null,
    Object? bookTimeStatus = null,
    Object? employeeScheduleStatus = null,
    Object? slots = null,
    Object? employeeSchedule = null,
    Object? employeeStatus = null,
    Object? employeeShifts = freezed,
    Object? selectedShift = freezed,
    Object? selectedTime = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      employeeShiftsStatus: null == employeeShiftsStatus
          ? _value.employeeShiftsStatus
          : employeeShiftsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      bookTimeStatus: null == bookTimeStatus
          ? _value.bookTimeStatus
          : bookTimeStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      employeeScheduleStatus: null == employeeScheduleStatus
          ? _value.employeeScheduleStatus
          : employeeScheduleStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      slots: null == slots
          ? _value.slots
          : slots // ignore: cast_nullable_to_non_nullable
              as List<TimeScheduleModel>,
      employeeSchedule: null == employeeSchedule
          ? _value.employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduleElement?>,
      employeeStatus: null == employeeStatus
          ? _value.employeeStatus
          : employeeStatus // ignore: cast_nullable_to_non_nullable
              as int,
      employeeShifts: freezed == employeeShifts
          ? _value.employeeShifts
          : employeeShifts // ignore: cast_nullable_to_non_nullable
              as List<CustomEmployeeShiftsModel?>?,
      selectedShift: freezed == selectedShift
          ? _value.selectedShift
          : selectedShift // ignore: cast_nullable_to_non_nullable
              as CustomEmployeeShiftsModel?,
      selectedTime: freezed == selectedTime
          ? _value.selectedTime
          : selectedTime // ignore: cast_nullable_to_non_nullable
              as TimeScheduleModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeesStateImplCopyWith<$Res>
    implements $EmployeesStateCopyWith<$Res> {
  factory _$$EmployeesStateImplCopyWith(_$EmployeesStateImpl value,
          $Res Function(_$EmployeesStateImpl) then) =
      __$$EmployeesStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState status,
      NetworkState employeeShiftsStatus,
      NetworkState bookTimeStatus,
      NetworkState employeeScheduleStatus,
      List<TimeScheduleModel> slots,
      List<EmployeeScheduleElement?> employeeSchedule,
      int employeeStatus,
      List<CustomEmployeeShiftsModel?>? employeeShifts,
      CustomEmployeeShiftsModel? selectedShift,
      TimeScheduleModel? selectedTime,
      String? errorMessage});
}

/// @nodoc
class __$$EmployeesStateImplCopyWithImpl<$Res>
    extends _$EmployeesStateCopyWithImpl<$Res, _$EmployeesStateImpl>
    implements _$$EmployeesStateImplCopyWith<$Res> {
  __$$EmployeesStateImplCopyWithImpl(
      _$EmployeesStateImpl _value, $Res Function(_$EmployeesStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? employeeShiftsStatus = null,
    Object? bookTimeStatus = null,
    Object? employeeScheduleStatus = null,
    Object? slots = null,
    Object? employeeSchedule = null,
    Object? employeeStatus = null,
    Object? employeeShifts = freezed,
    Object? selectedShift = freezed,
    Object? selectedTime = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_$EmployeesStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      employeeShiftsStatus: null == employeeShiftsStatus
          ? _value.employeeShiftsStatus
          : employeeShiftsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      bookTimeStatus: null == bookTimeStatus
          ? _value.bookTimeStatus
          : bookTimeStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      employeeScheduleStatus: null == employeeScheduleStatus
          ? _value.employeeScheduleStatus
          : employeeScheduleStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      slots: null == slots
          ? _value._slots
          : slots // ignore: cast_nullable_to_non_nullable
              as List<TimeScheduleModel>,
      employeeSchedule: null == employeeSchedule
          ? _value._employeeSchedule
          : employeeSchedule // ignore: cast_nullable_to_non_nullable
              as List<EmployeeScheduleElement?>,
      employeeStatus: null == employeeStatus
          ? _value.employeeStatus
          : employeeStatus // ignore: cast_nullable_to_non_nullable
              as int,
      employeeShifts: freezed == employeeShifts
          ? _value._employeeShifts
          : employeeShifts // ignore: cast_nullable_to_non_nullable
              as List<CustomEmployeeShiftsModel?>?,
      selectedShift: freezed == selectedShift
          ? _value.selectedShift
          : selectedShift // ignore: cast_nullable_to_non_nullable
              as CustomEmployeeShiftsModel?,
      selectedTime: freezed == selectedTime
          ? _value.selectedTime
          : selectedTime // ignore: cast_nullable_to_non_nullable
              as TimeScheduleModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$EmployeesStateImpl extends _EmployeesState {
  const _$EmployeesStateImpl(
      {this.status = NetworkState.idle,
      this.employeeShiftsStatus = NetworkState.idle,
      this.bookTimeStatus = NetworkState.idle,
      this.employeeScheduleStatus = NetworkState.idle,
      final List<TimeScheduleModel> slots = const [],
      final List<EmployeeScheduleElement?> employeeSchedule = const [],
      this.employeeStatus = 0,
      final List<CustomEmployeeShiftsModel?>? employeeShifts,
      this.selectedShift,
      this.selectedTime,
      this.errorMessage})
      : _slots = slots,
        _employeeSchedule = employeeSchedule,
        _employeeShifts = employeeShifts,
        super._();

  @override
  @JsonKey()
  final NetworkState status;
  @override
  @JsonKey()
  final NetworkState employeeShiftsStatus;
  @override
  @JsonKey()
  final NetworkState bookTimeStatus;
  @override
  @JsonKey()
  final NetworkState employeeScheduleStatus;
  final List<TimeScheduleModel> _slots;
  @override
  @JsonKey()
  List<TimeScheduleModel> get slots {
    if (_slots is EqualUnmodifiableListView) return _slots;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_slots);
  }

  final List<EmployeeScheduleElement?> _employeeSchedule;
  @override
  @JsonKey()
  List<EmployeeScheduleElement?> get employeeSchedule {
    if (_employeeSchedule is EqualUnmodifiableListView)
      return _employeeSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_employeeSchedule);
  }

  @override
  @JsonKey()
  final int employeeStatus;
  final List<CustomEmployeeShiftsModel?>? _employeeShifts;
  @override
  List<CustomEmployeeShiftsModel?>? get employeeShifts {
    final value = _employeeShifts;
    if (value == null) return null;
    if (_employeeShifts is EqualUnmodifiableListView) return _employeeShifts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final CustomEmployeeShiftsModel? selectedShift;
  @override
  final TimeScheduleModel? selectedTime;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'EmployeesState(status: $status, employeeShiftsStatus: $employeeShiftsStatus, bookTimeStatus: $bookTimeStatus, employeeScheduleStatus: $employeeScheduleStatus, slots: $slots, employeeSchedule: $employeeSchedule, employeeStatus: $employeeStatus, employeeShifts: $employeeShifts, selectedShift: $selectedShift, selectedTime: $selectedTime, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeesStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.employeeShiftsStatus, employeeShiftsStatus) ||
                other.employeeShiftsStatus == employeeShiftsStatus) &&
            (identical(other.bookTimeStatus, bookTimeStatus) ||
                other.bookTimeStatus == bookTimeStatus) &&
            (identical(other.employeeScheduleStatus, employeeScheduleStatus) ||
                other.employeeScheduleStatus == employeeScheduleStatus) &&
            const DeepCollectionEquality().equals(other._slots, _slots) &&
            const DeepCollectionEquality()
                .equals(other._employeeSchedule, _employeeSchedule) &&
            (identical(other.employeeStatus, employeeStatus) ||
                other.employeeStatus == employeeStatus) &&
            const DeepCollectionEquality()
                .equals(other._employeeShifts, _employeeShifts) &&
            (identical(other.selectedShift, selectedShift) ||
                other.selectedShift == selectedShift) &&
            (identical(other.selectedTime, selectedTime) ||
                other.selectedTime == selectedTime) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      employeeShiftsStatus,
      bookTimeStatus,
      employeeScheduleStatus,
      const DeepCollectionEquality().hash(_slots),
      const DeepCollectionEquality().hash(_employeeSchedule),
      employeeStatus,
      const DeepCollectionEquality().hash(_employeeShifts),
      selectedShift,
      selectedTime,
      errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeesStateImplCopyWith<_$EmployeesStateImpl> get copyWith =>
      __$$EmployeesStateImplCopyWithImpl<_$EmployeesStateImpl>(
          this, _$identity);
}

abstract class _EmployeesState extends EmployeesState {
  const factory _EmployeesState(
      {final NetworkState status,
      final NetworkState employeeShiftsStatus,
      final NetworkState bookTimeStatus,
      final NetworkState employeeScheduleStatus,
      final List<TimeScheduleModel> slots,
      final List<EmployeeScheduleElement?> employeeSchedule,
      final int employeeStatus,
      final List<CustomEmployeeShiftsModel?>? employeeShifts,
      final CustomEmployeeShiftsModel? selectedShift,
      final TimeScheduleModel? selectedTime,
      final String? errorMessage}) = _$EmployeesStateImpl;
  const _EmployeesState._() : super._();

  @override
  NetworkState get status;
  @override
  NetworkState get employeeShiftsStatus;
  @override
  NetworkState get bookTimeStatus;
  @override
  NetworkState get employeeScheduleStatus;
  @override
  List<TimeScheduleModel> get slots;
  @override
  List<EmployeeScheduleElement?> get employeeSchedule;
  @override
  int get employeeStatus;
  @override
  List<CustomEmployeeShiftsModel?>? get employeeShifts;
  @override
  CustomEmployeeShiftsModel? get selectedShift;
  @override
  TimeScheduleModel? get selectedTime;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$EmployeesStateImplCopyWith<_$EmployeesStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
