// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_accept_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickAcceptResponseModel _$QuickAcceptResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickAcceptResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickAcceptResponseModel {
  String? get message => throw _privateConstructorUsedError;
  QuickAcceptDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickAcceptResponseModelCopyWith<QuickAcceptResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickAcceptResponseModelCopyWith<$Res> {
  factory $QuickAcceptResponseModelCopyWith(QuickAcceptResponseModel value,
          $Res Function(QuickAcceptResponseModel) then) =
      _$QuickAcceptResponseModelCopyWithImpl<$Res, QuickAcceptResponseModel>;
  @useResult
  $Res call({String? message, QuickAcceptDataModel? data});

  $QuickAcceptDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuickAcceptResponseModelCopyWithImpl<$Res,
        $Val extends QuickAcceptResponseModel>
    implements $QuickAcceptResponseModelCopyWith<$Res> {
  _$QuickAcceptResponseModelCopyWithImpl(this._value, this._then);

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
              as QuickAcceptDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickAcceptDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuickAcceptDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickAcceptResponseModelImplCopyWith<$Res>
    implements $QuickAcceptResponseModelCopyWith<$Res> {
  factory _$$QuickAcceptResponseModelImplCopyWith(
          _$QuickAcceptResponseModelImpl value,
          $Res Function(_$QuickAcceptResponseModelImpl) then) =
      __$$QuickAcceptResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, QuickAcceptDataModel? data});

  @override
  $QuickAcceptDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuickAcceptResponseModelImplCopyWithImpl<$Res>
    extends _$QuickAcceptResponseModelCopyWithImpl<$Res,
        _$QuickAcceptResponseModelImpl>
    implements _$$QuickAcceptResponseModelImplCopyWith<$Res> {
  __$$QuickAcceptResponseModelImplCopyWithImpl(
      _$QuickAcceptResponseModelImpl _value,
      $Res Function(_$QuickAcceptResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$QuickAcceptResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickAcceptDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickAcceptResponseModelImpl implements _QuickAcceptResponseModel {
  const _$QuickAcceptResponseModelImpl({this.message, this.data});

  factory _$QuickAcceptResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickAcceptResponseModelImplFromJson(json);

  @override
  final String? message;
  @override
  final QuickAcceptDataModel? data;

  @override
  String toString() {
    return 'QuickAcceptResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickAcceptResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickAcceptResponseModelImplCopyWith<_$QuickAcceptResponseModelImpl>
      get copyWith => __$$QuickAcceptResponseModelImplCopyWithImpl<
          _$QuickAcceptResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickAcceptResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickAcceptResponseModel implements QuickAcceptResponseModel {
  const factory _QuickAcceptResponseModel(
      {final String? message,
      final QuickAcceptDataModel? data}) = _$QuickAcceptResponseModelImpl;

  factory _QuickAcceptResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuickAcceptResponseModelImpl.fromJson;

  @override
  String? get message;
  @override
  QuickAcceptDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$QuickAcceptResponseModelImplCopyWith<_$QuickAcceptResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickAcceptDataModel _$QuickAcceptDataModelFromJson(Map<String, dynamic> json) {
  return _QuickAcceptDataModel.fromJson(json);
}

/// @nodoc
mixin _$QuickAcceptDataModel {
  @JsonKey(fromJson: tryParseQuickRequest)
  QuickRequestModel? get request => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  int? get orderId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickAcceptDataModelCopyWith<QuickAcceptDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickAcceptDataModelCopyWith<$Res> {
  factory $QuickAcceptDataModelCopyWith(QuickAcceptDataModel value,
          $Res Function(QuickAcceptDataModel) then) =
      _$QuickAcceptDataModelCopyWithImpl<$Res, QuickAcceptDataModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: tryParseQuickRequest) QuickRequestModel? request,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) int? orderId});

  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class _$QuickAcceptDataModelCopyWithImpl<$Res,
        $Val extends QuickAcceptDataModel>
    implements $QuickAcceptDataModelCopyWith<$Res> {
  _$QuickAcceptDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? request = freezed,
    Object? orderId = freezed,
  }) {
    return _then(_value.copyWith(
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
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
abstract class _$$QuickAcceptDataModelImplCopyWith<$Res>
    implements $QuickAcceptDataModelCopyWith<$Res> {
  factory _$$QuickAcceptDataModelImplCopyWith(_$QuickAcceptDataModelImpl value,
          $Res Function(_$QuickAcceptDataModelImpl) then) =
      __$$QuickAcceptDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: tryParseQuickRequest) QuickRequestModel? request,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) int? orderId});

  @override
  $QuickRequestModelCopyWith<$Res>? get request;
}

/// @nodoc
class __$$QuickAcceptDataModelImplCopyWithImpl<$Res>
    extends _$QuickAcceptDataModelCopyWithImpl<$Res, _$QuickAcceptDataModelImpl>
    implements _$$QuickAcceptDataModelImplCopyWith<$Res> {
  __$$QuickAcceptDataModelImplCopyWithImpl(_$QuickAcceptDataModelImpl _value,
      $Res Function(_$QuickAcceptDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? request = freezed,
    Object? orderId = freezed,
  }) {
    return _then(_$QuickAcceptDataModelImpl(
      request: freezed == request
          ? _value.request
          : request // ignore: cast_nullable_to_non_nullable
              as QuickRequestModel?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickAcceptDataModelImpl implements _QuickAcceptDataModel {
  const _$QuickAcceptDataModelImpl(
      {@JsonKey(fromJson: tryParseQuickRequest) this.request,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) this.orderId});

  factory _$QuickAcceptDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickAcceptDataModelImplFromJson(json);

  @override
  @JsonKey(fromJson: tryParseQuickRequest)
  final QuickRequestModel? request;
  @override
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  final int? orderId;

  @override
  String toString() {
    return 'QuickAcceptDataModel(request: $request, orderId: $orderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickAcceptDataModelImpl &&
            (identical(other.request, request) || other.request == request) &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, request, orderId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickAcceptDataModelImplCopyWith<_$QuickAcceptDataModelImpl>
      get copyWith =>
          __$$QuickAcceptDataModelImplCopyWithImpl<_$QuickAcceptDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickAcceptDataModelImplToJson(
      this,
    );
  }
}

abstract class _QuickAcceptDataModel implements QuickAcceptDataModel {
  const factory _QuickAcceptDataModel(
      {@JsonKey(fromJson: tryParseQuickRequest)
      final QuickRequestModel? request,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
      final int? orderId}) = _$QuickAcceptDataModelImpl;

  factory _QuickAcceptDataModel.fromJson(Map<String, dynamic> json) =
      _$QuickAcceptDataModelImpl.fromJson;

  @override
  @JsonKey(fromJson: tryParseQuickRequest)
  QuickRequestModel? get request;
  @override
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  int? get orderId;
  @override
  @JsonKey(ignore: true)
  _$$QuickAcceptDataModelImplCopyWith<_$QuickAcceptDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
