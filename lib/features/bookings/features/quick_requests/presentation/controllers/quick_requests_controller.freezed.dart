// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_requests_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QuickRequestsState {
  NetworkState get status => throw _privateConstructorUsedError;
  List<QuickRequestModel> get requests => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  int? get acceptingRequestId => throw _privateConstructorUsedError;
  int? get rejectingRequestId => throw _privateConstructorUsedError;
  int? get withdrawingRequestId => throw _privateConstructorUsedError;
  int? get ignoringRequestId => throw _privateConstructorUsedError;
  String? get actionError => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $QuickRequestsStateCopyWith<QuickRequestsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestsStateCopyWith<$Res> {
  factory $QuickRequestsStateCopyWith(
          QuickRequestsState value, $Res Function(QuickRequestsState) then) =
      _$QuickRequestsStateCopyWithImpl<$Res, QuickRequestsState>;
  @useResult
  $Res call(
      {NetworkState status,
      List<QuickRequestModel> requests,
      String? errorMessage,
      int? acceptingRequestId,
      int? rejectingRequestId,
      int? withdrawingRequestId,
      int? ignoringRequestId,
      String? actionError});
}

/// @nodoc
class _$QuickRequestsStateCopyWithImpl<$Res, $Val extends QuickRequestsState>
    implements $QuickRequestsStateCopyWith<$Res> {
  _$QuickRequestsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? requests = null,
    Object? errorMessage = freezed,
    Object? acceptingRequestId = freezed,
    Object? rejectingRequestId = freezed,
    Object? withdrawingRequestId = freezed,
    Object? ignoringRequestId = freezed,
    Object? actionError = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      requests: null == requests
          ? _value.requests
          : requests // ignore: cast_nullable_to_non_nullable
              as List<QuickRequestModel>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      acceptingRequestId: freezed == acceptingRequestId
          ? _value.acceptingRequestId
          : acceptingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      rejectingRequestId: freezed == rejectingRequestId
          ? _value.rejectingRequestId
          : rejectingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      withdrawingRequestId: freezed == withdrawingRequestId
          ? _value.withdrawingRequestId
          : withdrawingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      ignoringRequestId: freezed == ignoringRequestId
          ? _value.ignoringRequestId
          : ignoringRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      actionError: freezed == actionError
          ? _value.actionError
          : actionError // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickRequestsStateImplCopyWith<$Res>
    implements $QuickRequestsStateCopyWith<$Res> {
  factory _$$QuickRequestsStateImplCopyWith(_$QuickRequestsStateImpl value,
          $Res Function(_$QuickRequestsStateImpl) then) =
      __$$QuickRequestsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState status,
      List<QuickRequestModel> requests,
      String? errorMessage,
      int? acceptingRequestId,
      int? rejectingRequestId,
      int? withdrawingRequestId,
      int? ignoringRequestId,
      String? actionError});
}

/// @nodoc
class __$$QuickRequestsStateImplCopyWithImpl<$Res>
    extends _$QuickRequestsStateCopyWithImpl<$Res, _$QuickRequestsStateImpl>
    implements _$$QuickRequestsStateImplCopyWith<$Res> {
  __$$QuickRequestsStateImplCopyWithImpl(_$QuickRequestsStateImpl _value,
      $Res Function(_$QuickRequestsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? requests = null,
    Object? errorMessage = freezed,
    Object? acceptingRequestId = freezed,
    Object? rejectingRequestId = freezed,
    Object? withdrawingRequestId = freezed,
    Object? ignoringRequestId = freezed,
    Object? actionError = freezed,
  }) {
    return _then(_$QuickRequestsStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      requests: null == requests
          ? _value._requests
          : requests // ignore: cast_nullable_to_non_nullable
              as List<QuickRequestModel>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      acceptingRequestId: freezed == acceptingRequestId
          ? _value.acceptingRequestId
          : acceptingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      rejectingRequestId: freezed == rejectingRequestId
          ? _value.rejectingRequestId
          : rejectingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      withdrawingRequestId: freezed == withdrawingRequestId
          ? _value.withdrawingRequestId
          : withdrawingRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      ignoringRequestId: freezed == ignoringRequestId
          ? _value.ignoringRequestId
          : ignoringRequestId // ignore: cast_nullable_to_non_nullable
              as int?,
      actionError: freezed == actionError
          ? _value.actionError
          : actionError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$QuickRequestsStateImpl extends _QuickRequestsState {
  const _$QuickRequestsStateImpl(
      {this.status = NetworkState.idle,
      final List<QuickRequestModel> requests = const [],
      this.errorMessage,
      this.acceptingRequestId,
      this.rejectingRequestId,
      this.withdrawingRequestId,
      this.ignoringRequestId,
      this.actionError})
      : _requests = requests,
        super._();

  @override
  @JsonKey()
  final NetworkState status;
  final List<QuickRequestModel> _requests;
  @override
  @JsonKey()
  List<QuickRequestModel> get requests {
    if (_requests is EqualUnmodifiableListView) return _requests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_requests);
  }

  @override
  final String? errorMessage;
  @override
  final int? acceptingRequestId;
  @override
  final int? rejectingRequestId;
  @override
  final int? withdrawingRequestId;
  @override
  final int? ignoringRequestId;
  @override
  final String? actionError;

  @override
  String toString() {
    return 'QuickRequestsState(status: $status, requests: $requests, errorMessage: $errorMessage, acceptingRequestId: $acceptingRequestId, rejectingRequestId: $rejectingRequestId, withdrawingRequestId: $withdrawingRequestId, ignoringRequestId: $ignoringRequestId, actionError: $actionError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestsStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._requests, _requests) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.acceptingRequestId, acceptingRequestId) ||
                other.acceptingRequestId == acceptingRequestId) &&
            (identical(other.rejectingRequestId, rejectingRequestId) ||
                other.rejectingRequestId == rejectingRequestId) &&
            (identical(other.withdrawingRequestId, withdrawingRequestId) ||
                other.withdrawingRequestId == withdrawingRequestId) &&
            (identical(other.ignoringRequestId, ignoringRequestId) ||
                other.ignoringRequestId == ignoringRequestId) &&
            (identical(other.actionError, actionError) ||
                other.actionError == actionError));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_requests),
      errorMessage,
      acceptingRequestId,
      rejectingRequestId,
      withdrawingRequestId,
      ignoringRequestId,
      actionError);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestsStateImplCopyWith<_$QuickRequestsStateImpl> get copyWith =>
      __$$QuickRequestsStateImplCopyWithImpl<_$QuickRequestsStateImpl>(
          this, _$identity);
}

abstract class _QuickRequestsState extends QuickRequestsState {
  const factory _QuickRequestsState(
      {final NetworkState status,
      final List<QuickRequestModel> requests,
      final String? errorMessage,
      final int? acceptingRequestId,
      final int? rejectingRequestId,
      final int? withdrawingRequestId,
      final int? ignoringRequestId,
      final String? actionError}) = _$QuickRequestsStateImpl;
  const _QuickRequestsState._() : super._();

  @override
  NetworkState get status;
  @override
  List<QuickRequestModel> get requests;
  @override
  String? get errorMessage;
  @override
  int? get acceptingRequestId;
  @override
  int? get rejectingRequestId;
  @override
  int? get withdrawingRequestId;
  @override
  int? get ignoringRequestId;
  @override
  String? get actionError;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestsStateImplCopyWith<_$QuickRequestsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
