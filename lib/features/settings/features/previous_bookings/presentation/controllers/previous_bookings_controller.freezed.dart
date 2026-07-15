// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'previous_bookings_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PreviousBookingsState {
  NetworkState get previousOrdersStatus => throw _privateConstructorUsedError;
  List<PreviousBookingsOrder?> get previousOrders =>
      throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PreviousBookingsStateCopyWith<PreviousBookingsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviousBookingsStateCopyWith<$Res> {
  factory $PreviousBookingsStateCopyWith(PreviousBookingsState value,
          $Res Function(PreviousBookingsState) then) =
      _$PreviousBookingsStateCopyWithImpl<$Res, PreviousBookingsState>;
  @useResult
  $Res call(
      {NetworkState previousOrdersStatus,
      List<PreviousBookingsOrder?> previousOrders,
      String? errorMessage});
}

/// @nodoc
class _$PreviousBookingsStateCopyWithImpl<$Res,
        $Val extends PreviousBookingsState>
    implements $PreviousBookingsStateCopyWith<$Res> {
  _$PreviousBookingsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousOrdersStatus = null,
    Object? previousOrders = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      previousOrdersStatus: null == previousOrdersStatus
          ? _value.previousOrdersStatus
          : previousOrdersStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      previousOrders: null == previousOrders
          ? _value.previousOrders
          : previousOrders // ignore: cast_nullable_to_non_nullable
              as List<PreviousBookingsOrder?>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PreviousBookingsStateImplCopyWith<$Res>
    implements $PreviousBookingsStateCopyWith<$Res> {
  factory _$$PreviousBookingsStateImplCopyWith(
          _$PreviousBookingsStateImpl value,
          $Res Function(_$PreviousBookingsStateImpl) then) =
      __$$PreviousBookingsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState previousOrdersStatus,
      List<PreviousBookingsOrder?> previousOrders,
      String? errorMessage});
}

/// @nodoc
class __$$PreviousBookingsStateImplCopyWithImpl<$Res>
    extends _$PreviousBookingsStateCopyWithImpl<$Res,
        _$PreviousBookingsStateImpl>
    implements _$$PreviousBookingsStateImplCopyWith<$Res> {
  __$$PreviousBookingsStateImplCopyWithImpl(_$PreviousBookingsStateImpl _value,
      $Res Function(_$PreviousBookingsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousOrdersStatus = null,
    Object? previousOrders = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$PreviousBookingsStateImpl(
      previousOrdersStatus: null == previousOrdersStatus
          ? _value.previousOrdersStatus
          : previousOrdersStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      previousOrders: null == previousOrders
          ? _value._previousOrders
          : previousOrders // ignore: cast_nullable_to_non_nullable
              as List<PreviousBookingsOrder?>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$PreviousBookingsStateImpl extends _PreviousBookingsState {
  const _$PreviousBookingsStateImpl(
      {this.previousOrdersStatus = NetworkState.idle,
      final List<PreviousBookingsOrder?> previousOrders = const [],
      this.errorMessage})
      : _previousOrders = previousOrders,
        super._();

  @override
  @JsonKey()
  final NetworkState previousOrdersStatus;
  final List<PreviousBookingsOrder?> _previousOrders;
  @override
  @JsonKey()
  List<PreviousBookingsOrder?> get previousOrders {
    if (_previousOrders is EqualUnmodifiableListView) return _previousOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_previousOrders);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'PreviousBookingsState(previousOrdersStatus: $previousOrdersStatus, previousOrders: $previousOrders, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviousBookingsStateImpl &&
            (identical(other.previousOrdersStatus, previousOrdersStatus) ||
                other.previousOrdersStatus == previousOrdersStatus) &&
            const DeepCollectionEquality()
                .equals(other._previousOrders, _previousOrders) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, previousOrdersStatus,
      const DeepCollectionEquality().hash(_previousOrders), errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PreviousBookingsStateImplCopyWith<_$PreviousBookingsStateImpl>
      get copyWith => __$$PreviousBookingsStateImplCopyWithImpl<
          _$PreviousBookingsStateImpl>(this, _$identity);
}

abstract class _PreviousBookingsState extends PreviousBookingsState {
  const factory _PreviousBookingsState(
      {final NetworkState previousOrdersStatus,
      final List<PreviousBookingsOrder?> previousOrders,
      final String? errorMessage}) = _$PreviousBookingsStateImpl;
  const _PreviousBookingsState._() : super._();

  @override
  NetworkState get previousOrdersStatus;
  @override
  List<PreviousBookingsOrder?> get previousOrders;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$PreviousBookingsStateImplCopyWith<_$PreviousBookingsStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
