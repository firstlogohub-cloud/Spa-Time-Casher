// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_request_details_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QuickRequestDetailsState {
  NetworkState get status => throw _privateConstructorUsedError;
  QuickRequestModel? get request => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $QuickRequestDetailsStateCopyWith<QuickRequestDetailsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestDetailsStateCopyWith<$Res> {
  factory $QuickRequestDetailsStateCopyWith(QuickRequestDetailsState value,
          $Res Function(QuickRequestDetailsState) then) =
      _$QuickRequestDetailsStateCopyWithImpl<$Res, QuickRequestDetailsState>;
  @useResult
  $Res call(
      {NetworkState status, QuickRequestModel? request, String? errorMessage});

  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class _$QuickRequestDetailsStateCopyWithImpl<$Res,
        $Val extends QuickRequestDetailsState>
    implements $QuickRequestDetailsStateCopyWith<$Res> {
  _$QuickRequestDetailsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? request = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestModelCopyWith<$Res>? get request {
    if (_value.request == null) {
      return null;
    }

    return $QuickRequestModelCopyWith<$Res>(_value.request!, (value) {
      return _then(_value.copyWith(request: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRequestDetailsStateImplCopyWith<$Res>
    implements $QuickRequestDetailsStateCopyWith<$Res> {
  factory _$$QuickRequestDetailsStateImplCopyWith(
          _$QuickRequestDetailsStateImpl value,
          $Res Function(_$QuickRequestDetailsStateImpl) then) =
      __$$QuickRequestDetailsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState status, QuickRequestModel? request, String? errorMessage});

  @override
  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class __$$QuickRequestDetailsStateImplCopyWithImpl<$Res>
    extends _$QuickRequestDetailsStateCopyWithImpl<$Res,
        _$QuickRequestDetailsStateImpl>
    implements _$$QuickRequestDetailsStateImplCopyWith<$Res> {
  __$$QuickRequestDetailsStateImplCopyWithImpl(
      _$QuickRequestDetailsStateImpl _value,
      $Res Function(_$QuickRequestDetailsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? request = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_$QuickRequestDetailsStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$QuickRequestDetailsStateImpl extends _QuickRequestDetailsState {
  const _$QuickRequestDetailsStateImpl(
      {this.status = NetworkState.idle, this.request, this.errorMessage})
      : super._();

  @override
  @JsonKey()
  final NetworkState status;
  @override
  final QuickRequestModel? request;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'QuickRequestDetailsState(status: $status, request: $request, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestDetailsStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.request, request) || other.request == request) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, request, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestDetailsStateImplCopyWith<_$QuickRequestDetailsStateImpl>
      get copyWith => __$$QuickRequestDetailsStateImplCopyWithImpl<
          _$QuickRequestDetailsStateImpl>(this, _$identity);
}

abstract class _QuickRequestDetailsState extends QuickRequestDetailsState {
  const factory _QuickRequestDetailsState(
      {final NetworkState status,
      final QuickRequestModel? request,
      final String? errorMessage}) = _$QuickRequestDetailsStateImpl;
  const _QuickRequestDetailsState._() : super._();

  @override
  NetworkState get status;
  @override
  QuickRequestModel? get request;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestDetailsStateImplCopyWith<_$QuickRequestDetailsStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
