// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_comments_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TicketCommentsResponseModel _$TicketCommentsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _TicketCommentsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$TicketCommentsResponseModel {
  @JsonKey(name: "message")
  List<MessageData?>? get comments => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TicketCommentsResponseModelCopyWith<TicketCommentsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketCommentsResponseModelCopyWith<$Res> {
  factory $TicketCommentsResponseModelCopyWith(
          TicketCommentsResponseModel value,
          $Res Function(TicketCommentsResponseModel) then) =
      _$TicketCommentsResponseModelCopyWithImpl<$Res,
          TicketCommentsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "message") List<MessageData?>? comments,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class _$TicketCommentsResponseModelCopyWithImpl<$Res,
        $Val extends TicketCommentsResponseModel>
    implements $TicketCommentsResponseModelCopyWith<$Res> {
  _$TicketCommentsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? comments = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      comments: freezed == comments
          ? _value.comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<MessageData?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TicketCommentsResponseModelImplCopyWith<$Res>
    implements $TicketCommentsResponseModelCopyWith<$Res> {
  factory _$$TicketCommentsResponseModelImplCopyWith(
          _$TicketCommentsResponseModelImpl value,
          $Res Function(_$TicketCommentsResponseModelImpl) then) =
      __$$TicketCommentsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "message") List<MessageData?>? comments,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class __$$TicketCommentsResponseModelImplCopyWithImpl<$Res>
    extends _$TicketCommentsResponseModelCopyWithImpl<$Res,
        _$TicketCommentsResponseModelImpl>
    implements _$$TicketCommentsResponseModelImplCopyWith<$Res> {
  __$$TicketCommentsResponseModelImplCopyWithImpl(
      _$TicketCommentsResponseModelImpl _value,
      $Res Function(_$TicketCommentsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? comments = freezed,
    Object? code = freezed,
  }) {
    return _then(_$TicketCommentsResponseModelImpl(
      comments: freezed == comments
          ? _value._comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<MessageData?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketCommentsResponseModelImpl
    implements _TicketCommentsResponseModel {
  const _$TicketCommentsResponseModelImpl(
      {@JsonKey(name: "message") final List<MessageData?>? comments,
      @JsonKey(name: "code") this.code})
      : _comments = comments;

  factory _$TicketCommentsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TicketCommentsResponseModelImplFromJson(json);

  final List<MessageData?>? _comments;
  @override
  @JsonKey(name: "message")
  List<MessageData?>? get comments {
    final value = _comments;
    if (value == null) return null;
    if (_comments is EqualUnmodifiableListView) return _comments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'TicketCommentsResponseModel(comments: $comments, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketCommentsResponseModelImpl &&
            const DeepCollectionEquality().equals(other._comments, _comments) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_comments), code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketCommentsResponseModelImplCopyWith<_$TicketCommentsResponseModelImpl>
      get copyWith => __$$TicketCommentsResponseModelImplCopyWithImpl<
          _$TicketCommentsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketCommentsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _TicketCommentsResponseModel
    implements TicketCommentsResponseModel {
  const factory _TicketCommentsResponseModel(
          {@JsonKey(name: "message") final List<MessageData?>? comments,
          @JsonKey(name: "code") final int? code}) =
      _$TicketCommentsResponseModelImpl;

  factory _TicketCommentsResponseModel.fromJson(Map<String, dynamic> json) =
      _$TicketCommentsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "message")
  List<MessageData?>? get comments;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$TicketCommentsResponseModelImplCopyWith<_$TicketCommentsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MessageData _$MessageDataFromJson(Map<String, dynamic> json) {
  return _MessageData.fromJson(json);
}

/// @nodoc
mixin _$MessageData {
  @JsonKey(name: "title")
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: "sender")
  String? get sender => throw _privateConstructorUsedError;
  @JsonKey(name: "receiver")
  String? get receiver => throw _privateConstructorUsedError;
  @JsonKey(name: "content")
  String? get content => throw _privateConstructorUsedError;
  @JsonKey(name: "comment_date")
  String? get commentDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageDataCopyWith<MessageData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageDataCopyWith<$Res> {
  factory $MessageDataCopyWith(
          MessageData value, $Res Function(MessageData) then) =
      _$MessageDataCopyWithImpl<$Res, MessageData>;
  @useResult
  $Res call(
      {@JsonKey(name: "title") String? title,
      @JsonKey(name: "sender") String? sender,
      @JsonKey(name: "receiver") String? receiver,
      @JsonKey(name: "content") String? content,
      @JsonKey(name: "comment_date") String? commentDate});
}

/// @nodoc
class _$MessageDataCopyWithImpl<$Res, $Val extends MessageData>
    implements $MessageDataCopyWith<$Res> {
  _$MessageDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? sender = freezed,
    Object? receiver = freezed,
    Object? content = freezed,
    Object? commentDate = freezed,
  }) {
    return _then(_value.copyWith(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      sender: freezed == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as String?,
      receiver: freezed == receiver
          ? _value.receiver
          : receiver // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      commentDate: freezed == commentDate
          ? _value.commentDate
          : commentDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageDataImplCopyWith<$Res>
    implements $MessageDataCopyWith<$Res> {
  factory _$$MessageDataImplCopyWith(
          _$MessageDataImpl value, $Res Function(_$MessageDataImpl) then) =
      __$$MessageDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "title") String? title,
      @JsonKey(name: "sender") String? sender,
      @JsonKey(name: "receiver") String? receiver,
      @JsonKey(name: "content") String? content,
      @JsonKey(name: "comment_date") String? commentDate});
}

/// @nodoc
class __$$MessageDataImplCopyWithImpl<$Res>
    extends _$MessageDataCopyWithImpl<$Res, _$MessageDataImpl>
    implements _$$MessageDataImplCopyWith<$Res> {
  __$$MessageDataImplCopyWithImpl(
      _$MessageDataImpl _value, $Res Function(_$MessageDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? sender = freezed,
    Object? receiver = freezed,
    Object? content = freezed,
    Object? commentDate = freezed,
  }) {
    return _then(_$MessageDataImpl(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      sender: freezed == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as String?,
      receiver: freezed == receiver
          ? _value.receiver
          : receiver // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      commentDate: freezed == commentDate
          ? _value.commentDate
          : commentDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageDataImpl implements _MessageData {
  const _$MessageDataImpl(
      {@JsonKey(name: "title") this.title,
      @JsonKey(name: "sender") this.sender,
      @JsonKey(name: "receiver") this.receiver,
      @JsonKey(name: "content") this.content,
      @JsonKey(name: "comment_date") this.commentDate});

  factory _$MessageDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageDataImplFromJson(json);

  @override
  @JsonKey(name: "title")
  final String? title;
  @override
  @JsonKey(name: "sender")
  final String? sender;
  @override
  @JsonKey(name: "receiver")
  final String? receiver;
  @override
  @JsonKey(name: "content")
  final String? content;
  @override
  @JsonKey(name: "comment_date")
  final String? commentDate;

  @override
  String toString() {
    return 'MessageData(title: $title, sender: $sender, receiver: $receiver, content: $content, commentDate: $commentDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageDataImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.sender, sender) || other.sender == sender) &&
            (identical(other.receiver, receiver) ||
                other.receiver == receiver) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.commentDate, commentDate) ||
                other.commentDate == commentDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, sender, receiver, content, commentDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageDataImplCopyWith<_$MessageDataImpl> get copyWith =>
      __$$MessageDataImplCopyWithImpl<_$MessageDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageDataImplToJson(
      this,
    );
  }
}

abstract class _MessageData implements MessageData {
  const factory _MessageData(
          {@JsonKey(name: "title") final String? title,
          @JsonKey(name: "sender") final String? sender,
          @JsonKey(name: "receiver") final String? receiver,
          @JsonKey(name: "content") final String? content,
          @JsonKey(name: "comment_date") final String? commentDate}) =
      _$MessageDataImpl;

  factory _MessageData.fromJson(Map<String, dynamic> json) =
      _$MessageDataImpl.fromJson;

  @override
  @JsonKey(name: "title")
  String? get title;
  @override
  @JsonKey(name: "sender")
  String? get sender;
  @override
  @JsonKey(name: "receiver")
  String? get receiver;
  @override
  @JsonKey(name: "content")
  String? get content;
  @override
  @JsonKey(name: "comment_date")
  String? get commentDate;
  @override
  @JsonKey(ignore: true)
  _$$MessageDataImplCopyWith<_$MessageDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
