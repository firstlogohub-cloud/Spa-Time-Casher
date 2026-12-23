// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_reject_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickRejectResponseModel _$QuickRejectResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRejectResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRejectResponseModel {
  String? get message => throw _privateConstructorUsedError;
  QuickRejectDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRejectResponseModelCopyWith<QuickRejectResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRejectResponseModelCopyWith<$Res> {
  factory $QuickRejectResponseModelCopyWith(QuickRejectResponseModel value,
          $Res Function(QuickRejectResponseModel) then) =
      _$QuickRejectResponseModelCopyWithImpl<$Res, QuickRejectResponseModel>;
  @useResult
  $Res call({String? message, QuickRejectDataModel? data});

  $QuickRejectDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuickRejectResponseModelCopyWithImpl<$Res,
        $Val extends QuickRejectResponseModel>
    implements $QuickRejectResponseModelCopyWith<$Res> {
  _$QuickRejectResponseModelCopyWithImpl(this._value, this._then);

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
              as QuickRejectDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRejectDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuickRejectDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRejectResponseModelImplCopyWith<$Res>
    implements $QuickRejectResponseModelCopyWith<$Res> {
  factory _$$QuickRejectResponseModelImplCopyWith(
          _$QuickRejectResponseModelImpl value,
          $Res Function(_$QuickRejectResponseModelImpl) then) =
      __$$QuickRejectResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, QuickRejectDataModel? data});

  @override
  $QuickRejectDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuickRejectResponseModelImplCopyWithImpl<$Res>
    extends _$QuickRejectResponseModelCopyWithImpl<$Res,
        _$QuickRejectResponseModelImpl>
    implements _$$QuickRejectResponseModelImplCopyWith<$Res> {
  __$$QuickRejectResponseModelImplCopyWithImpl(
      _$QuickRejectResponseModelImpl _value,
      $Res Function(_$QuickRejectResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$QuickRejectResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickRejectDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRejectResponseModelImpl implements _QuickRejectResponseModel {
  const _$QuickRejectResponseModelImpl({this.message, this.data});

  factory _$QuickRejectResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRejectResponseModelImplFromJson(json);

  @override
  final String? message;
  @override
  final QuickRejectDataModel? data;

  @override
  String toString() {
    return 'QuickRejectResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRejectResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRejectResponseModelImplCopyWith<_$QuickRejectResponseModelImpl>
      get copyWith => __$$QuickRejectResponseModelImplCopyWithImpl<
          _$QuickRejectResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRejectResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRejectResponseModel implements QuickRejectResponseModel {
  const factory _QuickRejectResponseModel(
      {final String? message,
      final QuickRejectDataModel? data}) = _$QuickRejectResponseModelImpl;

  factory _QuickRejectResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuickRejectResponseModelImpl.fromJson;

  @override
  String? get message;
  @override
  QuickRejectDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$QuickRejectResponseModelImplCopyWith<_$QuickRejectResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickRejectDataModel _$QuickRejectDataModelFromJson(Map<String, dynamic> json) {
  return _QuickRejectDataModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRejectDataModel {
  QuickRequestModel? get request => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRejectDataModelCopyWith<QuickRejectDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRejectDataModelCopyWith<$Res> {
  factory $QuickRejectDataModelCopyWith(QuickRejectDataModel value,
          $Res Function(QuickRejectDataModel) then) =
      _$QuickRejectDataModelCopyWithImpl<$Res, QuickRejectDataModel>;
  @useResult
  $Res call({QuickRequestModel? request});

  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class _$QuickRejectDataModelCopyWithImpl<$Res,
        $Val extends QuickRejectDataModel>
    implements $QuickRejectDataModelCopyWith<$Res> {
  _$QuickRejectDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? request = freezed,
  }) {
    return _then(_value.copyWith(
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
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
abstract class _$$QuickRejectDataModelImplCopyWith<$Res>
    implements $QuickRejectDataModelCopyWith<$Res> {
  factory _$$QuickRejectDataModelImplCopyWith(_$QuickRejectDataModelImpl value,
          $Res Function(_$QuickRejectDataModelImpl) then) =
      __$$QuickRejectDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({QuickRequestModel? request});

  @override
  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class __$$QuickRejectDataModelImplCopyWithImpl<$Res>
    extends _$QuickRejectDataModelCopyWithImpl<$Res, _$QuickRejectDataModelImpl>
    implements _$$QuickRejectDataModelImplCopyWith<$Res> {
  __$$QuickRejectDataModelImplCopyWithImpl(_$QuickRejectDataModelImpl _value,
      $Res Function(_$QuickRejectDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? request = freezed,
  }) {
    return _then(_$QuickRejectDataModelImpl(
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRejectDataModelImpl implements _QuickRejectDataModel {
  const _$QuickRejectDataModelImpl({this.request});

  factory _$QuickRejectDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRejectDataModelImplFromJson(json);

  @override
  final QuickRequestModel? request;

  @override
  String toString() {
    return 'QuickRejectDataModel(request: $request)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRejectDataModelImpl &&
            (identical(other.request, request) || other.request == request));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, request);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRejectDataModelImplCopyWith<_$QuickRejectDataModelImpl>
      get copyWith =>
          __$$QuickRejectDataModelImplCopyWithImpl<_$QuickRejectDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRejectDataModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRejectDataModel implements QuickRejectDataModel {
  const factory _QuickRejectDataModel({final QuickRequestModel? request}) =
      _$QuickRejectDataModelImpl;

  factory _QuickRejectDataModel.fromJson(Map<String, dynamic> json) =
      _$QuickRejectDataModelImpl.fromJson;

  @override
  QuickRequestModel? get request;
  @override
  @JsonKey(ignore: true)
  _$$QuickRejectDataModelImplCopyWith<_$QuickRejectDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
