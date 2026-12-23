// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_request_details_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickRequestDetailsResponseModel _$QuickRequestDetailsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestDetailsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestDetailsResponseModel {
  String? get message => throw _privateConstructorUsedError;
  QuickRequestModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestDetailsResponseModelCopyWith<QuickRequestDetailsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestDetailsResponseModelCopyWith<$Res> {
  factory $QuickRequestDetailsResponseModelCopyWith(
          QuickRequestDetailsResponseModel value,
          $Res Function(QuickRequestDetailsResponseModel) then) =
      _$QuickRequestDetailsResponseModelCopyWithImpl<$Res,
          QuickRequestDetailsResponseModel>;
  @useResult
  $Res call({String? message, QuickRequestModel? data});

  $QuickRequestModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuickRequestDetailsResponseModelCopyWithImpl<$Res,
        $Val extends QuickRequestDetailsResponseModel>
    implements $QuickRequestDetailsResponseModelCopyWith<$Res> {
  _$QuickRequestDetailsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuickRequestModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRequestDetailsResponseModelImplCopyWith<$Res>
    implements $QuickRequestDetailsResponseModelCopyWith<$Res> {
  factory _$$QuickRequestDetailsResponseModelImplCopyWith(
          _$QuickRequestDetailsResponseModelImpl value,
          $Res Function(_$QuickRequestDetailsResponseModelImpl) then) =
      __$$QuickRequestDetailsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, QuickRequestModel? data});

  @override
  $QuickRequestModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuickRequestDetailsResponseModelImplCopyWithImpl<$Res>
    extends _$QuickRequestDetailsResponseModelCopyWithImpl<$Res,
        _$QuickRequestDetailsResponseModelImpl>
    implements _$$QuickRequestDetailsResponseModelImplCopyWith<$Res> {
  __$$QuickRequestDetailsResponseModelImplCopyWithImpl(
      _$QuickRequestDetailsResponseModelImpl _value,
      $Res Function(_$QuickRequestDetailsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$QuickRequestDetailsResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestDetailsResponseModelImpl
    implements _QuickRequestDetailsResponseModel {
  const _$QuickRequestDetailsResponseModelImpl({this.message, this.data});

  factory _$QuickRequestDetailsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$QuickRequestDetailsResponseModelImplFromJson(json);

  @override
  final String? message;
  @override
  final QuickRequestModel? data;

  @override
  String toString() {
    return 'QuickRequestDetailsResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestDetailsResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestDetailsResponseModelImplCopyWith<
          _$QuickRequestDetailsResponseModelImpl>
      get copyWith => __$$QuickRequestDetailsResponseModelImplCopyWithImpl<
          _$QuickRequestDetailsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestDetailsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestDetailsResponseModel
    implements QuickRequestDetailsResponseModel {
  const factory _QuickRequestDetailsResponseModel(
      {final String? message,
      final QuickRequestModel? data}) = _$QuickRequestDetailsResponseModelImpl;

  factory _QuickRequestDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$QuickRequestDetailsResponseModelImpl.fromJson;

  @override
  String? get message;
  @override
  QuickRequestModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestDetailsResponseModelImplCopyWith<
          _$QuickRequestDetailsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
