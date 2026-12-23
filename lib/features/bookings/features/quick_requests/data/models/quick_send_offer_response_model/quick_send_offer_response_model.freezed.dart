// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_send_offer_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickSendOfferResponseModel _$QuickSendOfferResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickSendOfferResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickSendOfferResponseModel {
  String? get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickSendOfferResponseModelCopyWith<QuickSendOfferResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickSendOfferResponseModelCopyWith<$Res> {
  factory $QuickSendOfferResponseModelCopyWith(
          QuickSendOfferResponseModel value,
          $Res Function(QuickSendOfferResponseModel) then) =
      _$QuickSendOfferResponseModelCopyWithImpl<$Res,
          QuickSendOfferResponseModel>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$QuickSendOfferResponseModelCopyWithImpl<$Res,
        $Val extends QuickSendOfferResponseModel>
    implements $QuickSendOfferResponseModelCopyWith<$Res> {
  _$QuickSendOfferResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickSendOfferResponseModelImplCopyWith<$Res>
    implements $QuickSendOfferResponseModelCopyWith<$Res> {
  factory _$$QuickSendOfferResponseModelImplCopyWith(
          _$QuickSendOfferResponseModelImpl value,
          $Res Function(_$QuickSendOfferResponseModelImpl) then) =
      __$$QuickSendOfferResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$QuickSendOfferResponseModelImplCopyWithImpl<$Res>
    extends _$QuickSendOfferResponseModelCopyWithImpl<$Res,
        _$QuickSendOfferResponseModelImpl>
    implements _$$QuickSendOfferResponseModelImplCopyWith<$Res> {
  __$$QuickSendOfferResponseModelImplCopyWithImpl(
      _$QuickSendOfferResponseModelImpl _value,
      $Res Function(_$QuickSendOfferResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$QuickSendOfferResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickSendOfferResponseModelImpl
    implements _QuickSendOfferResponseModel {
  const _$QuickSendOfferResponseModelImpl({this.message});

  factory _$QuickSendOfferResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$QuickSendOfferResponseModelImplFromJson(json);

  @override
  final String? message;

  @override
  String toString() {
    return 'QuickSendOfferResponseModel(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickSendOfferResponseModelImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickSendOfferResponseModelImplCopyWith<_$QuickSendOfferResponseModelImpl>
      get copyWith => __$$QuickSendOfferResponseModelImplCopyWithImpl<
          _$QuickSendOfferResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickSendOfferResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickSendOfferResponseModel
    implements QuickSendOfferResponseModel {
  const factory _QuickSendOfferResponseModel({final String? message}) =
      _$QuickSendOfferResponseModelImpl;

  factory _QuickSendOfferResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuickSendOfferResponseModelImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$QuickSendOfferResponseModelImplCopyWith<_$QuickSendOfferResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
