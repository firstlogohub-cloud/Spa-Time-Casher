// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'previous_bookings_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PreviousBookingsResponseModel _$PreviousBookingsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _PreviousBookingsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$PreviousBookingsResponseModel {
  @JsonKey(name: "order")
  List<PreviousBookingsOrder?>? get order => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PreviousBookingsResponseModelCopyWith<PreviousBookingsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviousBookingsResponseModelCopyWith<$Res> {
  factory $PreviousBookingsResponseModelCopyWith(
          PreviousBookingsResponseModel value,
          $Res Function(PreviousBookingsResponseModel) then) =
      _$PreviousBookingsResponseModelCopyWithImpl<$Res,
          PreviousBookingsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "order") List<PreviousBookingsOrder?>? order,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class _$PreviousBookingsResponseModelCopyWithImpl<$Res,
        $Val extends PreviousBookingsResponseModel>
    implements $PreviousBookingsResponseModelCopyWith<$Res> {
  _$PreviousBookingsResponseModelCopyWithImpl(this._value, this._then);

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
              as List<PreviousBookingsOrder?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PreviousBookingsResponseModelImplCopyWith<$Res>
    implements $PreviousBookingsResponseModelCopyWith<$Res> {
  factory _$$PreviousBookingsResponseModelImplCopyWith(
          _$PreviousBookingsResponseModelImpl value,
          $Res Function(_$PreviousBookingsResponseModelImpl) then) =
      __$$PreviousBookingsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "order") List<PreviousBookingsOrder?>? order,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class __$$PreviousBookingsResponseModelImplCopyWithImpl<$Res>
    extends _$PreviousBookingsResponseModelCopyWithImpl<$Res,
        _$PreviousBookingsResponseModelImpl>
    implements _$$PreviousBookingsResponseModelImplCopyWith<$Res> {
  __$$PreviousBookingsResponseModelImplCopyWithImpl(
      _$PreviousBookingsResponseModelImpl _value,
      $Res Function(_$PreviousBookingsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = freezed,
    Object? code = freezed,
  }) {
    return _then(_$PreviousBookingsResponseModelImpl(
      order: freezed == order
          ? _value._order
          : order // ignore: cast_nullable_to_non_nullable
              as List<PreviousBookingsOrder?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PreviousBookingsResponseModelImpl
    implements _PreviousBookingsResponseModel {
  const _$PreviousBookingsResponseModelImpl(
      {@JsonKey(name: "order") final List<PreviousBookingsOrder?>? order,
      @JsonKey(name: "code") this.code})
      : _order = order;

  factory _$PreviousBookingsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PreviousBookingsResponseModelImplFromJson(json);

  final List<PreviousBookingsOrder?>? _order;
  @override
  @JsonKey(name: "order")
  List<PreviousBookingsOrder?>? get order {
    final value = _order;
    if (value == null) return null;
    if (_order is EqualUnmodifiableListView) return _order;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'PreviousBookingsResponseModel(order: $order, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviousBookingsResponseModelImpl &&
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
  _$$PreviousBookingsResponseModelImplCopyWith<
          _$PreviousBookingsResponseModelImpl>
      get copyWith => __$$PreviousBookingsResponseModelImplCopyWithImpl<
          _$PreviousBookingsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PreviousBookingsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _PreviousBookingsResponseModel
    implements PreviousBookingsResponseModel {
  const factory _PreviousBookingsResponseModel(
          {@JsonKey(name: "order") final List<PreviousBookingsOrder?>? order,
          @JsonKey(name: "code") final int? code}) =
      _$PreviousBookingsResponseModelImpl;

  factory _PreviousBookingsResponseModel.fromJson(Map<String, dynamic> json) =
      _$PreviousBookingsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "order")
  List<PreviousBookingsOrder?>? get order;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$PreviousBookingsResponseModelImplCopyWith<
          _$PreviousBookingsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PreviousBookingsOrder _$PreviousBookingsOrderFromJson(
    Map<String, dynamic> json) {
  return _PreviousBookingsOrder.fromJson(json);
}

/// @nodoc
mixin _$PreviousBookingsOrder {
  @JsonKey(name: "number")
  int? get number => throw _privateConstructorUsedError;
  @JsonKey(name: "order_type")
  String? get orderType => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: "date")
  String? get date => throw _privateConstructorUsedError;
  @JsonKey(name: "client")
  String? get client => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PreviousBookingsOrderCopyWith<PreviousBookingsOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviousBookingsOrderCopyWith<$Res> {
  factory $PreviousBookingsOrderCopyWith(PreviousBookingsOrder value,
          $Res Function(PreviousBookingsOrder) then) =
      _$PreviousBookingsOrderCopyWithImpl<$Res, PreviousBookingsOrder>;
  @useResult
  $Res call(
      {@JsonKey(name: "number") int? number,
      @JsonKey(name: "order_type") String? orderType,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "date") String? date,
      @JsonKey(name: "client") String? client});
}

/// @nodoc
class _$PreviousBookingsOrderCopyWithImpl<$Res,
        $Val extends PreviousBookingsOrder>
    implements $PreviousBookingsOrderCopyWith<$Res> {
  _$PreviousBookingsOrderCopyWithImpl(this._value, this._then);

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
abstract class _$$PreviousBookingsOrderImplCopyWith<$Res>
    implements $PreviousBookingsOrderCopyWith<$Res> {
  factory _$$PreviousBookingsOrderImplCopyWith(
          _$PreviousBookingsOrderImpl value,
          $Res Function(_$PreviousBookingsOrderImpl) then) =
      __$$PreviousBookingsOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "number") int? number,
      @JsonKey(name: "order_type") String? orderType,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "date") String? date,
      @JsonKey(name: "client") String? client});
}

/// @nodoc
class __$$PreviousBookingsOrderImplCopyWithImpl<$Res>
    extends _$PreviousBookingsOrderCopyWithImpl<$Res,
        _$PreviousBookingsOrderImpl>
    implements _$$PreviousBookingsOrderImplCopyWith<$Res> {
  __$$PreviousBookingsOrderImplCopyWithImpl(_$PreviousBookingsOrderImpl _value,
      $Res Function(_$PreviousBookingsOrderImpl) _then)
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
    return _then(_$PreviousBookingsOrderImpl(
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
class _$PreviousBookingsOrderImpl implements _PreviousBookingsOrder {
  const _$PreviousBookingsOrderImpl(
      {@JsonKey(name: "number") this.number,
      @JsonKey(name: "order_type") this.orderType,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "date") this.date,
      @JsonKey(name: "client") this.client});

  factory _$PreviousBookingsOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$PreviousBookingsOrderImplFromJson(json);

  @override
  @JsonKey(name: "number")
  final int? number;
  @override
  @JsonKey(name: "order_type")
  final String? orderType;
  @override
  @JsonKey(name: "status")
  final int? status;
  @override
  @JsonKey(name: "date")
  final String? date;
  @override
  @JsonKey(name: "client")
  final String? client;

  @override
  String toString() {
    return 'PreviousBookingsOrder(number: $number, orderType: $orderType, status: $status, date: $date, client: $client)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviousBookingsOrderImpl &&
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
  _$$PreviousBookingsOrderImplCopyWith<_$PreviousBookingsOrderImpl>
      get copyWith => __$$PreviousBookingsOrderImplCopyWithImpl<
          _$PreviousBookingsOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PreviousBookingsOrderImplToJson(
      this,
    );
  }
}

abstract class _PreviousBookingsOrder implements PreviousBookingsOrder {
  const factory _PreviousBookingsOrder(
          {@JsonKey(name: "number") final int? number,
          @JsonKey(name: "order_type") final String? orderType,
          @JsonKey(name: "status") final int? status,
          @JsonKey(name: "date") final String? date,
          @JsonKey(name: "client") final String? client}) =
      _$PreviousBookingsOrderImpl;

  factory _PreviousBookingsOrder.fromJson(Map<String, dynamic> json) =
      _$PreviousBookingsOrderImpl.fromJson;

  @override
  @JsonKey(name: "number")
  int? get number;
  @override
  @JsonKey(name: "order_type")
  String? get orderType;
  @override
  @JsonKey(name: "status")
  int? get status;
  @override
  @JsonKey(name: "date")
  String? get date;
  @override
  @JsonKey(name: "client")
  String? get client;
  @override
  @JsonKey(ignore: true)
  _$$PreviousBookingsOrderImplCopyWith<_$PreviousBookingsOrderImpl>
      get copyWith => throw _privateConstructorUsedError;
}
