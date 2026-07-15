// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cancel_ticket_reasons_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CancelTicketReasonsResponseModel _$CancelTicketReasonsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _CancelTicketReasonsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$CancelTicketReasonsResponseModel {
  @JsonKey(name: "Reasons")
  List<Reason?>? get reasons => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CancelTicketReasonsResponseModelCopyWith<CancelTicketReasonsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CancelTicketReasonsResponseModelCopyWith<$Res> {
  factory $CancelTicketReasonsResponseModelCopyWith(
          CancelTicketReasonsResponseModel value,
          $Res Function(CancelTicketReasonsResponseModel) then) =
      _$CancelTicketReasonsResponseModelCopyWithImpl<$Res,
          CancelTicketReasonsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "Reasons") List<Reason?>? reasons,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class _$CancelTicketReasonsResponseModelCopyWithImpl<$Res,
        $Val extends CancelTicketReasonsResponseModel>
    implements $CancelTicketReasonsResponseModelCopyWith<$Res> {
  _$CancelTicketReasonsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reasons = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      reasons: freezed == reasons
          ? _value.reasons
          : reasons // ignore: cast_nullable_to_non_nullable
              as List<Reason?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CancelTicketReasonsResponseModelImplCopyWith<$Res>
    implements $CancelTicketReasonsResponseModelCopyWith<$Res> {
  factory _$$CancelTicketReasonsResponseModelImplCopyWith(
          _$CancelTicketReasonsResponseModelImpl value,
          $Res Function(_$CancelTicketReasonsResponseModelImpl) then) =
      __$$CancelTicketReasonsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "Reasons") List<Reason?>? reasons,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class __$$CancelTicketReasonsResponseModelImplCopyWithImpl<$Res>
    extends _$CancelTicketReasonsResponseModelCopyWithImpl<$Res,
        _$CancelTicketReasonsResponseModelImpl>
    implements _$$CancelTicketReasonsResponseModelImplCopyWith<$Res> {
  __$$CancelTicketReasonsResponseModelImplCopyWithImpl(
      _$CancelTicketReasonsResponseModelImpl _value,
      $Res Function(_$CancelTicketReasonsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reasons = freezed,
    Object? code = freezed,
  }) {
    return _then(_$CancelTicketReasonsResponseModelImpl(
      reasons: freezed == reasons
          ? _value._reasons
          : reasons // ignore: cast_nullable_to_non_nullable
              as List<Reason?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CancelTicketReasonsResponseModelImpl
    implements _CancelTicketReasonsResponseModel {
  const _$CancelTicketReasonsResponseModelImpl(
      {@JsonKey(name: "Reasons") final List<Reason?>? reasons,
      @JsonKey(name: "code") this.code})
      : _reasons = reasons;

  factory _$CancelTicketReasonsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CancelTicketReasonsResponseModelImplFromJson(json);

  final List<Reason?>? _reasons;
  @override
  @JsonKey(name: "Reasons")
  List<Reason?>? get reasons {
    final value = _reasons;
    if (value == null) return null;
    if (_reasons is EqualUnmodifiableListView) return _reasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'CancelTicketReasonsResponseModel(reasons: $reasons, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CancelTicketReasonsResponseModelImpl &&
            const DeepCollectionEquality().equals(other._reasons, _reasons) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_reasons), code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CancelTicketReasonsResponseModelImplCopyWith<
          _$CancelTicketReasonsResponseModelImpl>
      get copyWith => __$$CancelTicketReasonsResponseModelImplCopyWithImpl<
          _$CancelTicketReasonsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CancelTicketReasonsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _CancelTicketReasonsResponseModel
    implements CancelTicketReasonsResponseModel {
  const factory _CancelTicketReasonsResponseModel(
          {@JsonKey(name: "Reasons") final List<Reason?>? reasons,
          @JsonKey(name: "code") final int? code}) =
      _$CancelTicketReasonsResponseModelImpl;

  factory _CancelTicketReasonsResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$CancelTicketReasonsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "Reasons")
  List<Reason?>? get reasons;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$CancelTicketReasonsResponseModelImplCopyWith<
          _$CancelTicketReasonsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Reason _$ReasonFromJson(Map<String, dynamic> json) {
  return _Reason.fromJson(json);
}

/// @nodoc
mixin _$Reason {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  LocalizationModel? get message => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReasonCopyWith<Reason> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReasonCopyWith<$Res> {
  factory $ReasonCopyWith(Reason value, $Res Function(Reason) then) =
      _$ReasonCopyWithImpl<$Res, Reason>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "message") LocalizationModel? message,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt});

  $LocalizationModelCopyWith<$Res>? get message;
}

/// @nodoc
class _$ReasonCopyWithImpl<$Res, $Val extends Reason>
    implements $ReasonCopyWith<$Res> {
  _$ReasonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? message = freezed,
    Object? type = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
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

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get message {
    if (_value.message == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.message!, (value) {
      return _then(_value.copyWith(message: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReasonImplCopyWith<$Res> implements $ReasonCopyWith<$Res> {
  factory _$$ReasonImplCopyWith(
          _$ReasonImpl value, $Res Function(_$ReasonImpl) then) =
      __$$ReasonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "message") LocalizationModel? message,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt});

  @override
  $LocalizationModelCopyWith<$Res>? get message;
}

/// @nodoc
class __$$ReasonImplCopyWithImpl<$Res>
    extends _$ReasonCopyWithImpl<$Res, _$ReasonImpl>
    implements _$$ReasonImplCopyWith<$Res> {
  __$$ReasonImplCopyWithImpl(
      _$ReasonImpl _value, $Res Function(_$ReasonImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? message = freezed,
    Object? type = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ReasonImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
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
class _$ReasonImpl implements _Reason {
  const _$ReasonImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "type") this.type,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "updated_at") this.updatedAt});

  factory _$ReasonImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReasonImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "message")
  final LocalizationModel? message;
  @override
  @JsonKey(name: "type")
  final String? type;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;

  @override
  String toString() {
    return 'Reason(id: $id, message: $message, type: $type, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReasonImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, message, type, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReasonImplCopyWith<_$ReasonImpl> get copyWith =>
      __$$ReasonImplCopyWithImpl<_$ReasonImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReasonImplToJson(
      this,
    );
  }
}

abstract class _Reason implements Reason {
  const factory _Reason(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "message") final LocalizationModel? message,
      @JsonKey(name: "type") final String? type,
      @JsonKey(name: "created_at") final String? createdAt,
      @JsonKey(name: "updated_at") final String? updatedAt}) = _$ReasonImpl;

  factory _Reason.fromJson(Map<String, dynamic> json) = _$ReasonImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "message")
  LocalizationModel? get message;
  @override
  @JsonKey(name: "type")
  String? get type;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ReasonImplCopyWith<_$ReasonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
