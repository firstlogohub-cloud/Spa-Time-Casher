// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_ticketing_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MyTicketingState {
  NetworkState get myTicketStatus => throw _privateConstructorUsedError;
  NetworkState get cancelTicketReasonsStatus =>
      throw _privateConstructorUsedError;
  NetworkState get addCancelTicketReasonsStatus =>
      throw _privateConstructorUsedError;
  NetworkState get ticketCommentsStatus => throw _privateConstructorUsedError;
  NetworkState get sendCommentStatus => throw _privateConstructorUsedError;
  List<MessageData?> get comments => throw _privateConstructorUsedError;
  MyTicketResponseModel? get myTicket => throw _privateConstructorUsedError;
  CancelTicketReasonsResponseModel? get cancelTicketReasons =>
      throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MyTicketingStateCopyWith<MyTicketingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyTicketingStateCopyWith<$Res> {
  factory $MyTicketingStateCopyWith(
          MyTicketingState value, $Res Function(MyTicketingState) then) =
      _$MyTicketingStateCopyWithImpl<$Res, MyTicketingState>;
  @useResult
  $Res call(
      {NetworkState myTicketStatus,
      NetworkState cancelTicketReasonsStatus,
      NetworkState addCancelTicketReasonsStatus,
      NetworkState ticketCommentsStatus,
      NetworkState sendCommentStatus,
      List<MessageData?> comments,
      MyTicketResponseModel? myTicket,
      CancelTicketReasonsResponseModel? cancelTicketReasons,
      String? errorMessage});

  $MyTicketResponseModelCopyWith<$Res>? get myTicket;
  $CancelTicketReasonsResponseModelCopyWith<$Res>? get cancelTicketReasons;
}

/// @nodoc
class _$MyTicketingStateCopyWithImpl<$Res, $Val extends MyTicketingState>
    implements $MyTicketingStateCopyWith<$Res> {
  _$MyTicketingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? myTicketStatus = null,
    Object? cancelTicketReasonsStatus = null,
    Object? addCancelTicketReasonsStatus = null,
    Object? ticketCommentsStatus = null,
    Object? sendCommentStatus = null,
    Object? comments = null,
    Object? myTicket = freezed,
    Object? cancelTicketReasons = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      myTicketStatus: null == myTicketStatus
          ? _value.myTicketStatus
          : myTicketStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      cancelTicketReasonsStatus: null == cancelTicketReasonsStatus
          ? _value.cancelTicketReasonsStatus
          : cancelTicketReasonsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      addCancelTicketReasonsStatus: null == addCancelTicketReasonsStatus
          ? _value.addCancelTicketReasonsStatus
          : addCancelTicketReasonsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      ticketCommentsStatus: null == ticketCommentsStatus
          ? _value.ticketCommentsStatus
          : ticketCommentsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      sendCommentStatus: null == sendCommentStatus
          ? _value.sendCommentStatus
          : sendCommentStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      comments: null == comments
          ? _value.comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<MessageData?>,
      myTicket: freezed == myTicket
          ? _value.myTicket
          : myTicket // ignore: cast_nullable_to_non_nullable
              as MyTicketResponseModel?,
      cancelTicketReasons: freezed == cancelTicketReasons
          ? _value.cancelTicketReasons
          : cancelTicketReasons // ignore: cast_nullable_to_non_nullable
              as CancelTicketReasonsResponseModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MyTicketResponseModelCopyWith<$Res>? get myTicket {
    if (_value.myTicket == null) {
      return null;
    }

    return $MyTicketResponseModelCopyWith<$Res>(_value.myTicket!, (value) {
      return _then(_value.copyWith(myTicket: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CancelTicketReasonsResponseModelCopyWith<$Res>? get cancelTicketReasons {
    if (_value.cancelTicketReasons == null) {
      return null;
    }

    return $CancelTicketReasonsResponseModelCopyWith<$Res>(
        _value.cancelTicketReasons!, (value) {
      return _then(_value.copyWith(cancelTicketReasons: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MyTicketingStateImplCopyWith<$Res>
    implements $MyTicketingStateCopyWith<$Res> {
  factory _$$MyTicketingStateImplCopyWith(_$MyTicketingStateImpl value,
          $Res Function(_$MyTicketingStateImpl) then) =
      __$$MyTicketingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState myTicketStatus,
      NetworkState cancelTicketReasonsStatus,
      NetworkState addCancelTicketReasonsStatus,
      NetworkState ticketCommentsStatus,
      NetworkState sendCommentStatus,
      List<MessageData?> comments,
      MyTicketResponseModel? myTicket,
      CancelTicketReasonsResponseModel? cancelTicketReasons,
      String? errorMessage});

  @override
  $MyTicketResponseModelCopyWith<$Res>? get myTicket;
  @override
  $CancelTicketReasonsResponseModelCopyWith<$Res>? get cancelTicketReasons;
}

/// @nodoc
class __$$MyTicketingStateImplCopyWithImpl<$Res>
    extends _$MyTicketingStateCopyWithImpl<$Res, _$MyTicketingStateImpl>
    implements _$$MyTicketingStateImplCopyWith<$Res> {
  __$$MyTicketingStateImplCopyWithImpl(_$MyTicketingStateImpl _value,
      $Res Function(_$MyTicketingStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? myTicketStatus = null,
    Object? cancelTicketReasonsStatus = null,
    Object? addCancelTicketReasonsStatus = null,
    Object? ticketCommentsStatus = null,
    Object? sendCommentStatus = null,
    Object? comments = null,
    Object? myTicket = freezed,
    Object? cancelTicketReasons = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_$MyTicketingStateImpl(
      myTicketStatus: null == myTicketStatus
          ? _value.myTicketStatus
          : myTicketStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      cancelTicketReasonsStatus: null == cancelTicketReasonsStatus
          ? _value.cancelTicketReasonsStatus
          : cancelTicketReasonsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      addCancelTicketReasonsStatus: null == addCancelTicketReasonsStatus
          ? _value.addCancelTicketReasonsStatus
          : addCancelTicketReasonsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      ticketCommentsStatus: null == ticketCommentsStatus
          ? _value.ticketCommentsStatus
          : ticketCommentsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      sendCommentStatus: null == sendCommentStatus
          ? _value.sendCommentStatus
          : sendCommentStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      comments: null == comments
          ? _value._comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<MessageData?>,
      myTicket: freezed == myTicket
          ? _value.myTicket
          : myTicket // ignore: cast_nullable_to_non_nullable
              as MyTicketResponseModel?,
      cancelTicketReasons: freezed == cancelTicketReasons
          ? _value.cancelTicketReasons
          : cancelTicketReasons // ignore: cast_nullable_to_non_nullable
              as CancelTicketReasonsResponseModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$MyTicketingStateImpl extends _MyTicketingState {
  const _$MyTicketingStateImpl(
      {this.myTicketStatus = NetworkState.idle,
      this.cancelTicketReasonsStatus = NetworkState.idle,
      this.addCancelTicketReasonsStatus = NetworkState.idle,
      this.ticketCommentsStatus = NetworkState.idle,
      this.sendCommentStatus = NetworkState.idle,
      final List<MessageData?> comments = const [],
      this.myTicket,
      this.cancelTicketReasons,
      this.errorMessage})
      : _comments = comments,
        super._();

  @override
  @JsonKey()
  final NetworkState myTicketStatus;
  @override
  @JsonKey()
  final NetworkState cancelTicketReasonsStatus;
  @override
  @JsonKey()
  final NetworkState addCancelTicketReasonsStatus;
  @override
  @JsonKey()
  final NetworkState ticketCommentsStatus;
  @override
  @JsonKey()
  final NetworkState sendCommentStatus;
  final List<MessageData?> _comments;
  @override
  @JsonKey()
  List<MessageData?> get comments {
    if (_comments is EqualUnmodifiableListView) return _comments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_comments);
  }

  @override
  final MyTicketResponseModel? myTicket;
  @override
  final CancelTicketReasonsResponseModel? cancelTicketReasons;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'MyTicketingState(myTicketStatus: $myTicketStatus, cancelTicketReasonsStatus: $cancelTicketReasonsStatus, addCancelTicketReasonsStatus: $addCancelTicketReasonsStatus, ticketCommentsStatus: $ticketCommentsStatus, sendCommentStatus: $sendCommentStatus, comments: $comments, myTicket: $myTicket, cancelTicketReasons: $cancelTicketReasons, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyTicketingStateImpl &&
            (identical(other.myTicketStatus, myTicketStatus) ||
                other.myTicketStatus == myTicketStatus) &&
            (identical(other.cancelTicketReasonsStatus,
                    cancelTicketReasonsStatus) ||
                other.cancelTicketReasonsStatus == cancelTicketReasonsStatus) &&
            (identical(other.addCancelTicketReasonsStatus,
                    addCancelTicketReasonsStatus) ||
                other.addCancelTicketReasonsStatus ==
                    addCancelTicketReasonsStatus) &&
            (identical(other.ticketCommentsStatus, ticketCommentsStatus) ||
                other.ticketCommentsStatus == ticketCommentsStatus) &&
            (identical(other.sendCommentStatus, sendCommentStatus) ||
                other.sendCommentStatus == sendCommentStatus) &&
            const DeepCollectionEquality().equals(other._comments, _comments) &&
            (identical(other.myTicket, myTicket) ||
                other.myTicket == myTicket) &&
            (identical(other.cancelTicketReasons, cancelTicketReasons) ||
                other.cancelTicketReasons == cancelTicketReasons) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      myTicketStatus,
      cancelTicketReasonsStatus,
      addCancelTicketReasonsStatus,
      ticketCommentsStatus,
      sendCommentStatus,
      const DeepCollectionEquality().hash(_comments),
      myTicket,
      cancelTicketReasons,
      errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MyTicketingStateImplCopyWith<_$MyTicketingStateImpl> get copyWith =>
      __$$MyTicketingStateImplCopyWithImpl<_$MyTicketingStateImpl>(
          this, _$identity);
}

abstract class _MyTicketingState extends MyTicketingState {
  const factory _MyTicketingState(
      {final NetworkState myTicketStatus,
      final NetworkState cancelTicketReasonsStatus,
      final NetworkState addCancelTicketReasonsStatus,
      final NetworkState ticketCommentsStatus,
      final NetworkState sendCommentStatus,
      final List<MessageData?> comments,
      final MyTicketResponseModel? myTicket,
      final CancelTicketReasonsResponseModel? cancelTicketReasons,
      final String? errorMessage}) = _$MyTicketingStateImpl;
  const _MyTicketingState._() : super._();

  @override
  NetworkState get myTicketStatus;
  @override
  NetworkState get cancelTicketReasonsStatus;
  @override
  NetworkState get addCancelTicketReasonsStatus;
  @override
  NetworkState get ticketCommentsStatus;
  @override
  NetworkState get sendCommentStatus;
  @override
  List<MessageData?> get comments;
  @override
  MyTicketResponseModel? get myTicket;
  @override
  CancelTicketReasonsResponseModel? get cancelTicketReasons;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$MyTicketingStateImplCopyWith<_$MyTicketingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
