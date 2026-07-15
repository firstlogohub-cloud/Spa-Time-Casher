// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookings_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BookingsState {
// Orders List
  NetworkState get ordersStatus =>
      throw _privateConstructorUsedError; // Details
  NetworkState get detailsStatus =>
      throw _privateConstructorUsedError; // Update Status
  NetworkState get updateStatus =>
      throw _privateConstructorUsedError; // Cashier Check
  NetworkState get cashierStatus => throw _privateConstructorUsedError;
  List<OrderModel> get orders => throw _privateConstructorUsedError;
  List<TodayOrder?> get orderDetails => throw _privateConstructorUsedError;
  int? get orderId => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get successMessage => throw _privateConstructorUsedError;
  String? get updateErrorMessage => throw _privateConstructorUsedError;
  int? get updatingStatus => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $BookingsStateCopyWith<BookingsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingsStateCopyWith<$Res> {
  factory $BookingsStateCopyWith(
          BookingsState value, $Res Function(BookingsState) then) =
      _$BookingsStateCopyWithImpl<$Res, BookingsState>;
  @useResult
  $Res call(
      {NetworkState ordersStatus,
      NetworkState detailsStatus,
      NetworkState updateStatus,
      NetworkState cashierStatus,
      List<OrderModel> orders,
      List<TodayOrder?> orderDetails,
      int? orderId,
      String? errorMessage,
      String? successMessage,
      String? updateErrorMessage,
      int? updatingStatus});
}

/// @nodoc
class _$BookingsStateCopyWithImpl<$Res, $Val extends BookingsState>
    implements $BookingsStateCopyWith<$Res> {
  _$BookingsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ordersStatus = null,
    Object? detailsStatus = null,
    Object? updateStatus = null,
    Object? cashierStatus = null,
    Object? orders = null,
    Object? orderDetails = null,
    Object? orderId = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? updateErrorMessage = freezed,
    Object? updatingStatus = freezed,
  }) {
    return _then(_value.copyWith(
      ordersStatus: null == ordersStatus
          ? _value.ordersStatus
          : ordersStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      detailsStatus: null == detailsStatus
          ? _value.detailsStatus
          : detailsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      updateStatus: null == updateStatus
          ? _value.updateStatus
          : updateStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      cashierStatus: null == cashierStatus
          ? _value.cashierStatus
          : cashierStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderModel>,
      orderDetails: null == orderDetails
          ? _value.orderDetails
          : orderDetails // ignore: cast_nullable_to_non_nullable
              as List<TodayOrder?>,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      updateErrorMessage: freezed == updateErrorMessage
          ? _value.updateErrorMessage
          : updateErrorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      updatingStatus: freezed == updatingStatus
          ? _value.updatingStatus
          : updatingStatus // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BookingsStateImplCopyWith<$Res>
    implements $BookingsStateCopyWith<$Res> {
  factory _$$BookingsStateImplCopyWith(
          _$BookingsStateImpl value, $Res Function(_$BookingsStateImpl) then) =
      __$$BookingsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {NetworkState ordersStatus,
      NetworkState detailsStatus,
      NetworkState updateStatus,
      NetworkState cashierStatus,
      List<OrderModel> orders,
      List<TodayOrder?> orderDetails,
      int? orderId,
      String? errorMessage,
      String? successMessage,
      String? updateErrorMessage,
      int? updatingStatus});
}

/// @nodoc
class __$$BookingsStateImplCopyWithImpl<$Res>
    extends _$BookingsStateCopyWithImpl<$Res, _$BookingsStateImpl>
    implements _$$BookingsStateImplCopyWith<$Res> {
  __$$BookingsStateImplCopyWithImpl(
      _$BookingsStateImpl _value, $Res Function(_$BookingsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ordersStatus = null,
    Object? detailsStatus = null,
    Object? updateStatus = null,
    Object? cashierStatus = null,
    Object? orders = null,
    Object? orderDetails = null,
    Object? orderId = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? updateErrorMessage = freezed,
    Object? updatingStatus = freezed,
  }) {
    return _then(_$BookingsStateImpl(
      ordersStatus: null == ordersStatus
          ? _value.ordersStatus
          : ordersStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      detailsStatus: null == detailsStatus
          ? _value.detailsStatus
          : detailsStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      updateStatus: null == updateStatus
          ? _value.updateStatus
          : updateStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      cashierStatus: null == cashierStatus
          ? _value.cashierStatus
          : cashierStatus // ignore: cast_nullable_to_non_nullable
              as NetworkState,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderModel>,
      orderDetails: null == orderDetails
          ? _value._orderDetails
          : orderDetails // ignore: cast_nullable_to_non_nullable
              as List<TodayOrder?>,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      updateErrorMessage: freezed == updateErrorMessage
          ? _value.updateErrorMessage
          : updateErrorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      updatingStatus: freezed == updatingStatus
          ? _value.updatingStatus
          : updatingStatus // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$BookingsStateImpl extends _BookingsState {
  const _$BookingsStateImpl(
      {this.ordersStatus = NetworkState.idle,
      this.detailsStatus = NetworkState.idle,
      this.updateStatus = NetworkState.idle,
      this.cashierStatus = NetworkState.idle,
      final List<OrderModel> orders = const [],
      final List<TodayOrder?> orderDetails = const [],
      this.orderId,
      this.errorMessage,
      this.successMessage,
      this.updateErrorMessage,
      this.updatingStatus})
      : _orders = orders,
        _orderDetails = orderDetails,
        super._();

// Orders List
  @override
  @JsonKey()
  final NetworkState ordersStatus;
// Details
  @override
  @JsonKey()
  final NetworkState detailsStatus;
// Update Status
  @override
  @JsonKey()
  final NetworkState updateStatus;
// Cashier Check
  @override
  @JsonKey()
  final NetworkState cashierStatus;
  final List<OrderModel> _orders;
  @override
  @JsonKey()
  List<OrderModel> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  final List<TodayOrder?> _orderDetails;
  @override
  @JsonKey()
  List<TodayOrder?> get orderDetails {
    if (_orderDetails is EqualUnmodifiableListView) return _orderDetails;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orderDetails);
  }

  @override
  final int? orderId;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
  @override
  final String? updateErrorMessage;
  @override
  final int? updatingStatus;

  @override
  String toString() {
    return 'BookingsState(ordersStatus: $ordersStatus, detailsStatus: $detailsStatus, updateStatus: $updateStatus, cashierStatus: $cashierStatus, orders: $orders, orderDetails: $orderDetails, orderId: $orderId, errorMessage: $errorMessage, successMessage: $successMessage, updateErrorMessage: $updateErrorMessage, updatingStatus: $updatingStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingsStateImpl &&
            (identical(other.ordersStatus, ordersStatus) ||
                other.ordersStatus == ordersStatus) &&
            (identical(other.detailsStatus, detailsStatus) ||
                other.detailsStatus == detailsStatus) &&
            (identical(other.updateStatus, updateStatus) ||
                other.updateStatus == updateStatus) &&
            (identical(other.cashierStatus, cashierStatus) ||
                other.cashierStatus == cashierStatus) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            const DeepCollectionEquality()
                .equals(other._orderDetails, _orderDetails) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.updateErrorMessage, updateErrorMessage) ||
                other.updateErrorMessage == updateErrorMessage) &&
            (identical(other.updatingStatus, updatingStatus) ||
                other.updatingStatus == updatingStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      ordersStatus,
      detailsStatus,
      updateStatus,
      cashierStatus,
      const DeepCollectionEquality().hash(_orders),
      const DeepCollectionEquality().hash(_orderDetails),
      orderId,
      errorMessage,
      successMessage,
      updateErrorMessage,
      updatingStatus);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingsStateImplCopyWith<_$BookingsStateImpl> get copyWith =>
      __$$BookingsStateImplCopyWithImpl<_$BookingsStateImpl>(this, _$identity);
}

abstract class _BookingsState extends BookingsState {
  const factory _BookingsState(
      {final NetworkState ordersStatus,
      final NetworkState detailsStatus,
      final NetworkState updateStatus,
      final NetworkState cashierStatus,
      final List<OrderModel> orders,
      final List<TodayOrder?> orderDetails,
      final int? orderId,
      final String? errorMessage,
      final String? successMessage,
      final String? updateErrorMessage,
      final int? updatingStatus}) = _$BookingsStateImpl;
  const _BookingsState._() : super._();

  @override // Orders List
  NetworkState get ordersStatus;
  @override // Details
  NetworkState get detailsStatus;
  @override // Update Status
  NetworkState get updateStatus;
  @override // Cashier Check
  NetworkState get cashierStatus;
  @override
  List<OrderModel> get orders;
  @override
  List<TodayOrder?> get orderDetails;
  @override
  int? get orderId;
  @override
  String? get errorMessage;
  @override
  String? get successMessage;
  @override
  String? get updateErrorMessage;
  @override
  int? get updatingStatus;
  @override
  @JsonKey(ignore: true)
  _$$BookingsStateImplCopyWith<_$BookingsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
