// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_bookings_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TodayBookingsResponseModel _$TodayBookingsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _TodayBookingsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$TodayBookingsResponseModel {
  @JsonKey(name: 'order')
  List<OrderModel>? get order => throw _privateConstructorUsedError;
  @JsonKey(name: 'code')
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TodayBookingsResponseModelCopyWith<TodayBookingsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TodayBookingsResponseModelCopyWith<$Res> {
  factory $TodayBookingsResponseModelCopyWith(TodayBookingsResponseModel value,
          $Res Function(TodayBookingsResponseModel) then) =
      _$TodayBookingsResponseModelCopyWithImpl<$Res,
          TodayBookingsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'order') List<OrderModel>? order,
      @JsonKey(name: 'code') int? code});
}

/// @nodoc
class _$TodayBookingsResponseModelCopyWithImpl<$Res,
        $Val extends TodayBookingsResponseModel>
    implements $TodayBookingsResponseModelCopyWith<$Res> {
  _$TodayBookingsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      order: freezed == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as List<OrderModel>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TodayBookingsResponseModelImplCopyWith<$Res>
    implements $TodayBookingsResponseModelCopyWith<$Res> {
  factory _$$TodayBookingsResponseModelImplCopyWith(
          _$TodayBookingsResponseModelImpl value,
          $Res Function(_$TodayBookingsResponseModelImpl) then) =
      __$$TodayBookingsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'order') List<OrderModel>? order,
      @JsonKey(name: 'code') int? code});
}

/// @nodoc
class __$$TodayBookingsResponseModelImplCopyWithImpl<$Res>
    extends _$TodayBookingsResponseModelCopyWithImpl<$Res,
        _$TodayBookingsResponseModelImpl>
    implements _$$TodayBookingsResponseModelImplCopyWith<$Res> {
  __$$TodayBookingsResponseModelImplCopyWithImpl(
      _$TodayBookingsResponseModelImpl _value,
      $Res Function(_$TodayBookingsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = freezed,
    Object? code = freezed,
  }) {
    return _then(_$TodayBookingsResponseModelImpl(
      order: freezed == order
          ? _value._order
          : order // ignore: cast_nullable_to_non_nullable
              as List<OrderModel>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TodayBookingsResponseModelImpl implements _TodayBookingsResponseModel {
  const _$TodayBookingsResponseModelImpl(
      {@JsonKey(name: 'order') final List<OrderModel>? order,
      @JsonKey(name: 'code') this.code})
      : _order = order;

  factory _$TodayBookingsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TodayBookingsResponseModelImplFromJson(json);

  final List<OrderModel>? _order;
  @override
  @JsonKey(name: 'order')
  List<OrderModel>? get order {
    final value = _order;
    if (value == null) return null;
    if (_order is EqualUnmodifiableListView) return _order;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'code')
  final int? code;

  @override
  String toString() {
    return 'TodayBookingsResponseModel(order: $order, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodayBookingsResponseModelImpl &&
            const DeepCollectionEquality().equals(other._order, _order) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_order), code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TodayBookingsResponseModelImplCopyWith<_$TodayBookingsResponseModelImpl>
      get copyWith => __$$TodayBookingsResponseModelImplCopyWithImpl<
          _$TodayBookingsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TodayBookingsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _TodayBookingsResponseModel
    implements TodayBookingsResponseModel {
  const factory _TodayBookingsResponseModel(
          {@JsonKey(name: 'order') final List<OrderModel>? order,
          @JsonKey(name: 'code') final int? code}) =
      _$TodayBookingsResponseModelImpl;

  factory _TodayBookingsResponseModel.fromJson(Map<String, dynamic> json) =
      _$TodayBookingsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: 'order')
  List<OrderModel>? get order;
  @override
  @JsonKey(name: 'code')
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$TodayBookingsResponseModelImplCopyWith<_$TodayBookingsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) {
  return _OrderModel.fromJson(json);
}

/// @nodoc
mixin _$OrderModel {
  @JsonKey(name: 'number')
  int? get number => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_type')
  String? get orderType => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'date')
  String? get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'client')
  String? get client => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderModelCopyWith<OrderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderModelCopyWith<$Res> {
  factory $OrderModelCopyWith(
          OrderModel value, $Res Function(OrderModel) then) =
      _$OrderModelCopyWithImpl<$Res, OrderModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'number') int? number,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'date') String? date,
      @JsonKey(name: 'client') String? client});
}

/// @nodoc
class _$OrderModelCopyWithImpl<$Res, $Val extends OrderModel>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = freezed,
    Object? orderType = freezed,
    Object? status = freezed,
    Object? date = freezed,
    Object? client = freezed,
  }) {
    return _then(_value.copyWith(
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      orderType: freezed == orderType
          ? _value.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      client: freezed == client
          ? _value.client
          : client // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderModelImplCopyWith<$Res>
    implements $OrderModelCopyWith<$Res> {
  factory _$$OrderModelImplCopyWith(
          _$OrderModelImpl value, $Res Function(_$OrderModelImpl) then) =
      __$$OrderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'number') int? number,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'date') String? date,
      @JsonKey(name: 'client') String? client});
}

/// @nodoc
class __$$OrderModelImplCopyWithImpl<$Res>
    extends _$OrderModelCopyWithImpl<$Res, _$OrderModelImpl>
    implements _$$OrderModelImplCopyWith<$Res> {
  __$$OrderModelImplCopyWithImpl(
      _$OrderModelImpl _value, $Res Function(_$OrderModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = freezed,
    Object? orderType = freezed,
    Object? status = freezed,
    Object? date = freezed,
    Object? client = freezed,
  }) {
    return _then(_$OrderModelImpl(
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      orderType: freezed == orderType
          ? _value.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      client: freezed == client
          ? _value.client
          : client // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderModelImpl implements _OrderModel {
  const _$OrderModelImpl(
      {@JsonKey(name: 'number') this.number,
      @JsonKey(name: 'order_type') this.orderType,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'date') this.date,
      @JsonKey(name: 'client') this.client});

  factory _$OrderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderModelImplFromJson(json);

  @override
  @JsonKey(name: 'number')
  final int? number;
  @override
  @JsonKey(name: 'order_type')
  final String? orderType;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'date')
  final String? date;
  @override
  @JsonKey(name: 'client')
  final String? client;

  @override
  String toString() {
    return 'OrderModel(number: $number, orderType: $orderType, status: $status, date: $date, client: $client)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderModelImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.client, client) || other.client == client));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, number, orderType, status, date, client);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderModelImplCopyWith<_$OrderModelImpl> get copyWith =>
      __$$OrderModelImplCopyWithImpl<_$OrderModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderModelImplToJson(
      this,
    );
  }
}

abstract class _OrderModel implements OrderModel {
  const factory _OrderModel(
      {@JsonKey(name: 'number') final int? number,
      @JsonKey(name: 'order_type') final String? orderType,
      @JsonKey(name: 'status') final int? status,
      @JsonKey(name: 'date') final String? date,
      @JsonKey(name: 'client') final String? client}) = _$OrderModelImpl;

  factory _OrderModel.fromJson(Map<String, dynamic> json) =
      _$OrderModelImpl.fromJson;

  @override
  @JsonKey(name: 'number')
  int? get number;
  @override
  @JsonKey(name: 'order_type')
  String? get orderType;
  @override
  @JsonKey(name: 'status')
  int? get status;
  @override
  @JsonKey(name: 'date')
  String? get date;
  @override
  @JsonKey(name: 'client')
  String? get client;
  @override
  @JsonKey(ignore: true)
  _$$OrderModelImplCopyWith<_$OrderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
