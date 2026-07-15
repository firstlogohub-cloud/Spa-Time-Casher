// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_details_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BookingDetailsResponseModel _$BookingDetailsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _BookingDetailsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$BookingDetailsResponseModel {
  @JsonKey(name: "today_order")
  List<TodayOrder?>? get todayOrder => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int? get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BookingDetailsResponseModelCopyWith<BookingDetailsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingDetailsResponseModelCopyWith<$Res> {
  factory $BookingDetailsResponseModelCopyWith(
          BookingDetailsResponseModel value,
          $Res Function(BookingDetailsResponseModel) then) =
      _$BookingDetailsResponseModelCopyWithImpl<$Res,
          BookingDetailsResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "today_order") List<TodayOrder?>? todayOrder,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class _$BookingDetailsResponseModelCopyWithImpl<$Res,
        $Val extends BookingDetailsResponseModel>
    implements $BookingDetailsResponseModelCopyWith<$Res> {
  _$BookingDetailsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? todayOrder = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      todayOrder: freezed == todayOrder
          ? _value.todayOrder
          : todayOrder // ignore: cast_nullable_to_non_nullable
              as List<TodayOrder?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BookingDetailsResponseModelImplCopyWith<$Res>
    implements $BookingDetailsResponseModelCopyWith<$Res> {
  factory _$$BookingDetailsResponseModelImplCopyWith(
          _$BookingDetailsResponseModelImpl value,
          $Res Function(_$BookingDetailsResponseModelImpl) then) =
      __$$BookingDetailsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "today_order") List<TodayOrder?>? todayOrder,
      @JsonKey(name: "code") int? code});
}

/// @nodoc
class __$$BookingDetailsResponseModelImplCopyWithImpl<$Res>
    extends _$BookingDetailsResponseModelCopyWithImpl<$Res,
        _$BookingDetailsResponseModelImpl>
    implements _$$BookingDetailsResponseModelImplCopyWith<$Res> {
  __$$BookingDetailsResponseModelImplCopyWithImpl(
      _$BookingDetailsResponseModelImpl _value,
      $Res Function(_$BookingDetailsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? todayOrder = freezed,
    Object? code = freezed,
  }) {
    return _then(_$BookingDetailsResponseModelImpl(
      todayOrder: freezed == todayOrder
          ? _value._todayOrder
          : todayOrder // ignore: cast_nullable_to_non_nullable
              as List<TodayOrder?>?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingDetailsResponseModelImpl
    implements _BookingDetailsResponseModel {
  const _$BookingDetailsResponseModelImpl(
      {@JsonKey(name: "today_order") final List<TodayOrder?>? todayOrder,
      @JsonKey(name: "code") this.code})
      : _todayOrder = todayOrder;

  factory _$BookingDetailsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$BookingDetailsResponseModelImplFromJson(json);

  final List<TodayOrder?>? _todayOrder;
  @override
  @JsonKey(name: "today_order")
  List<TodayOrder?>? get todayOrder {
    final value = _todayOrder;
    if (value == null) return null;
    if (_todayOrder is EqualUnmodifiableListView) return _todayOrder;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "code")
  final int? code;

  @override
  String toString() {
    return 'BookingDetailsResponseModel(todayOrder: $todayOrder, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingDetailsResponseModelImpl &&
            const DeepCollectionEquality()
                .equals(other._todayOrder, _todayOrder) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_todayOrder), code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingDetailsResponseModelImplCopyWith<_$BookingDetailsResponseModelImpl>
      get copyWith => __$$BookingDetailsResponseModelImplCopyWithImpl<
          _$BookingDetailsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingDetailsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _BookingDetailsResponseModel
    implements BookingDetailsResponseModel {
  const factory _BookingDetailsResponseModel(
          {@JsonKey(name: "today_order") final List<TodayOrder?>? todayOrder,
          @JsonKey(name: "code") final int? code}) =
      _$BookingDetailsResponseModelImpl;

  factory _BookingDetailsResponseModel.fromJson(Map<String, dynamic> json) =
      _$BookingDetailsResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "today_order")
  List<TodayOrder?>? get todayOrder;
  @override
  @JsonKey(name: "code")
  int? get code;
  @override
  @JsonKey(ignore: true)
  _$$BookingDetailsResponseModelImplCopyWith<_$BookingDetailsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TodayOrder _$TodayOrderFromJson(Map<String, dynamic> json) {
  return _TodayOrder.fromJson(json);
}

/// @nodoc
mixin _$TodayOrder {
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
  @JsonKey(name: "mobile_no")
  String? get mobileNo => throw _privateConstructorUsedError;
  @JsonKey(name: "lng")
  String? get lng => throw _privateConstructorUsedError;
  @JsonKey(name: "lat")
  String? get lat => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_method")
  String? get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: "total")
  String? get total => throw _privateConstructorUsedError;
  @JsonKey(name: "ticket_id")
  int? get ticketId => throw _privateConstructorUsedError;
  @JsonKey(name: "reason")
  LocalizationModel? get reason => throw _privateConstructorUsedError;
  @JsonKey(name: "packages")
  String? get packages => throw _privateConstructorUsedError;
  @JsonKey(name: "services")
  BookDetailsServices? get services => throw _privateConstructorUsedError;
  @JsonKey(name: "employees")
  BookDetailsEmployees? get employees => throw _privateConstructorUsedError;
  @JsonKey(name: "start_time")
  String? get startTime => throw _privateConstructorUsedError;
  @JsonKey(name: "end_time")
  String? get endTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TodayOrderCopyWith<TodayOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TodayOrderCopyWith<$Res> {
  factory $TodayOrderCopyWith(
          TodayOrder value, $Res Function(TodayOrder) then) =
      _$TodayOrderCopyWithImpl<$Res, TodayOrder>;
  @useResult
  $Res call(
      {@JsonKey(name: "number") int? number,
      @JsonKey(name: "order_type") String? orderType,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "date") String? date,
      @JsonKey(name: "client") String? client,
      @JsonKey(name: "mobile_no") String? mobileNo,
      @JsonKey(name: "lng") String? lng,
      @JsonKey(name: "lat") String? lat,
      @JsonKey(name: "payment_method") String? paymentMethod,
      @JsonKey(name: "total") String? total,
      @JsonKey(name: "ticket_id") int? ticketId,
      @JsonKey(name: "reason") LocalizationModel? reason,
      @JsonKey(name: "packages") String? packages,
      @JsonKey(name: "services") BookDetailsServices? services,
      @JsonKey(name: "employees") BookDetailsEmployees? employees,
      @JsonKey(name: "start_time") String? startTime,
      @JsonKey(name: "end_time") String? endTime});

  $LocalizationModelCopyWith<$Res>? get reason;
  $BookDetailsServicesCopyWith<$Res>? get services;
  $BookDetailsEmployeesCopyWith<$Res>? get employees;
}

/// @nodoc
class _$TodayOrderCopyWithImpl<$Res, $Val extends TodayOrder>
    implements $TodayOrderCopyWith<$Res> {
  _$TodayOrderCopyWithImpl(this._value, this._then);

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
    Object? mobileNo = freezed,
    Object? lng = freezed,
    Object? lat = freezed,
    Object? paymentMethod = freezed,
    Object? total = freezed,
    Object? ticketId = freezed,
    Object? reason = freezed,
    Object? packages = freezed,
    Object? services = freezed,
    Object? employees = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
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
      mobileNo: freezed == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as String?,
      ticketId: freezed == ticketId
          ? _value.ticketId
          : ticketId // ignore: cast_nullable_to_non_nullable
              as int?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      packages: freezed == packages
          ? _value.packages
          : packages // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as BookDetailsServices?,
      employees: freezed == employees
          ? _value.employees
          : employees // ignore: cast_nullable_to_non_nullable
              as BookDetailsEmployees?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get reason {
    if (_value.reason == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.reason!, (value) {
      return _then(_value.copyWith(reason: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BookDetailsServicesCopyWith<$Res>? get services {
    if (_value.services == null) {
      return null;
    }

    return $BookDetailsServicesCopyWith<$Res>(_value.services!, (value) {
      return _then(_value.copyWith(services: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BookDetailsEmployeesCopyWith<$Res>? get employees {
    if (_value.employees == null) {
      return null;
    }

    return $BookDetailsEmployeesCopyWith<$Res>(_value.employees!, (value) {
      return _then(_value.copyWith(employees: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TodayOrderImplCopyWith<$Res>
    implements $TodayOrderCopyWith<$Res> {
  factory _$$TodayOrderImplCopyWith(
          _$TodayOrderImpl value, $Res Function(_$TodayOrderImpl) then) =
      __$$TodayOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "number") int? number,
      @JsonKey(name: "order_type") String? orderType,
      @JsonKey(name: "status") int? status,
      @JsonKey(name: "date") String? date,
      @JsonKey(name: "client") String? client,
      @JsonKey(name: "mobile_no") String? mobileNo,
      @JsonKey(name: "lng") String? lng,
      @JsonKey(name: "lat") String? lat,
      @JsonKey(name: "payment_method") String? paymentMethod,
      @JsonKey(name: "total") String? total,
      @JsonKey(name: "ticket_id") int? ticketId,
      @JsonKey(name: "reason") LocalizationModel? reason,
      @JsonKey(name: "packages") String? packages,
      @JsonKey(name: "services") BookDetailsServices? services,
      @JsonKey(name: "employees") BookDetailsEmployees? employees,
      @JsonKey(name: "start_time") String? startTime,
      @JsonKey(name: "end_time") String? endTime});

  @override
  $LocalizationModelCopyWith<$Res>? get reason;
  @override
  $BookDetailsServicesCopyWith<$Res>? get services;
  @override
  $BookDetailsEmployeesCopyWith<$Res>? get employees;
}

/// @nodoc
class __$$TodayOrderImplCopyWithImpl<$Res>
    extends _$TodayOrderCopyWithImpl<$Res, _$TodayOrderImpl>
    implements _$$TodayOrderImplCopyWith<$Res> {
  __$$TodayOrderImplCopyWithImpl(
      _$TodayOrderImpl _value, $Res Function(_$TodayOrderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = freezed,
    Object? orderType = freezed,
    Object? status = freezed,
    Object? date = freezed,
    Object? client = freezed,
    Object? mobileNo = freezed,
    Object? lng = freezed,
    Object? lat = freezed,
    Object? paymentMethod = freezed,
    Object? total = freezed,
    Object? ticketId = freezed,
    Object? reason = freezed,
    Object? packages = freezed,
    Object? services = freezed,
    Object? employees = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
  }) {
    return _then(_$TodayOrderImpl(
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
      mobileNo: freezed == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as String?,
      ticketId: freezed == ticketId
          ? _value.ticketId
          : ticketId // ignore: cast_nullable_to_non_nullable
              as int?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      packages: freezed == packages
          ? _value.packages
          : packages // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as BookDetailsServices?,
      employees: freezed == employees
          ? _value.employees
          : employees // ignore: cast_nullable_to_non_nullable
              as BookDetailsEmployees?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TodayOrderImpl implements _TodayOrder {
  const _$TodayOrderImpl(
      {@JsonKey(name: "number") this.number,
      @JsonKey(name: "order_type") this.orderType,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "date") this.date,
      @JsonKey(name: "client") this.client,
      @JsonKey(name: "mobile_no") this.mobileNo,
      @JsonKey(name: "lng") this.lng,
      @JsonKey(name: "lat") this.lat,
      @JsonKey(name: "payment_method") this.paymentMethod,
      @JsonKey(name: "total") this.total,
      @JsonKey(name: "ticket_id") this.ticketId,
      @JsonKey(name: "reason") this.reason,
      @JsonKey(name: "packages") this.packages,
      @JsonKey(name: "services") this.services,
      @JsonKey(name: "employees") this.employees,
      @JsonKey(name: "start_time") this.startTime,
      @JsonKey(name: "end_time") this.endTime});

  factory _$TodayOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$TodayOrderImplFromJson(json);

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
  @JsonKey(name: "mobile_no")
  final String? mobileNo;
  @override
  @JsonKey(name: "lng")
  final String? lng;
  @override
  @JsonKey(name: "lat")
  final String? lat;
  @override
  @JsonKey(name: "payment_method")
  final String? paymentMethod;
  @override
  @JsonKey(name: "total")
  final String? total;
  @override
  @JsonKey(name: "ticket_id")
  final int? ticketId;
  @override
  @JsonKey(name: "reason")
  final LocalizationModel? reason;
  @override
  @JsonKey(name: "packages")
  final String? packages;
  @override
  @JsonKey(name: "services")
  final BookDetailsServices? services;
  @override
  @JsonKey(name: "employees")
  final BookDetailsEmployees? employees;
  @override
  @JsonKey(name: "start_time")
  final String? startTime;
  @override
  @JsonKey(name: "end_time")
  final String? endTime;

  @override
  String toString() {
    return 'TodayOrder(number: $number, orderType: $orderType, status: $status, date: $date, client: $client, mobileNo: $mobileNo, lng: $lng, lat: $lat, paymentMethod: $paymentMethod, total: $total, ticketId: $ticketId, reason: $reason, packages: $packages, services: $services, employees: $employees, startTime: $startTime, endTime: $endTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodayOrderImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.client, client) || other.client == client) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.ticketId, ticketId) ||
                other.ticketId == ticketId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.packages, packages) ||
                other.packages == packages) &&
            (identical(other.services, services) ||
                other.services == services) &&
            (identical(other.employees, employees) ||
                other.employees == employees) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      number,
      orderType,
      status,
      date,
      client,
      mobileNo,
      lng,
      lat,
      paymentMethod,
      total,
      ticketId,
      reason,
      packages,
      services,
      employees,
      startTime,
      endTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TodayOrderImplCopyWith<_$TodayOrderImpl> get copyWith =>
      __$$TodayOrderImplCopyWithImpl<_$TodayOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TodayOrderImplToJson(
      this,
    );
  }
}

abstract class _TodayOrder implements TodayOrder {
  const factory _TodayOrder(
      {@JsonKey(name: "number") final int? number,
      @JsonKey(name: "order_type") final String? orderType,
      @JsonKey(name: "status") final int? status,
      @JsonKey(name: "date") final String? date,
      @JsonKey(name: "client") final String? client,
      @JsonKey(name: "mobile_no") final String? mobileNo,
      @JsonKey(name: "lng") final String? lng,
      @JsonKey(name: "lat") final String? lat,
      @JsonKey(name: "payment_method") final String? paymentMethod,
      @JsonKey(name: "total") final String? total,
      @JsonKey(name: "ticket_id") final int? ticketId,
      @JsonKey(name: "reason") final LocalizationModel? reason,
      @JsonKey(name: "packages") final String? packages,
      @JsonKey(name: "services") final BookDetailsServices? services,
      @JsonKey(name: "employees") final BookDetailsEmployees? employees,
      @JsonKey(name: "start_time") final String? startTime,
      @JsonKey(name: "end_time") final String? endTime}) = _$TodayOrderImpl;

  factory _TodayOrder.fromJson(Map<String, dynamic> json) =
      _$TodayOrderImpl.fromJson;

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
  @JsonKey(name: "mobile_no")
  String? get mobileNo;
  @override
  @JsonKey(name: "lng")
  String? get lng;
  @override
  @JsonKey(name: "lat")
  String? get lat;
  @override
  @JsonKey(name: "payment_method")
  String? get paymentMethod;
  @override
  @JsonKey(name: "total")
  String? get total;
  @override
  @JsonKey(name: "ticket_id")
  int? get ticketId;
  @override
  @JsonKey(name: "reason")
  LocalizationModel? get reason;
  @override
  @JsonKey(name: "packages")
  String? get packages;
  @override
  @JsonKey(name: "services")
  BookDetailsServices? get services;
  @override
  @JsonKey(name: "employees")
  BookDetailsEmployees? get employees;
  @override
  @JsonKey(name: "start_time")
  String? get startTime;
  @override
  @JsonKey(name: "end_time")
  String? get endTime;
  @override
  @JsonKey(ignore: true)
  _$$TodayOrderImplCopyWith<_$TodayOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BookDetailsEmployees _$BookDetailsEmployeesFromJson(Map<String, dynamic> json) {
  return _BookDetailsEmployees.fromJson(json);
}

/// @nodoc
mixin _$BookDetailsEmployees {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  LocalizationModel? get name => throw _privateConstructorUsedError;
  @JsonKey(name: "photo")
  String? get photo => throw _privateConstructorUsedError;
  @JsonKey(name: "photo_url")
  String? get photoUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BookDetailsEmployeesCopyWith<BookDetailsEmployees> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookDetailsEmployeesCopyWith<$Res> {
  factory $BookDetailsEmployeesCopyWith(BookDetailsEmployees value,
          $Res Function(BookDetailsEmployees) then) =
      _$BookDetailsEmployeesCopyWithImpl<$Res, BookDetailsEmployees>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name,
      @JsonKey(name: "photo") String? photo,
      @JsonKey(name: "photo_url") String? photoUrl});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$BookDetailsEmployeesCopyWithImpl<$Res,
        $Val extends BookDetailsEmployees>
    implements $BookDetailsEmployeesCopyWith<$Res> {
  _$BookDetailsEmployeesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BookDetailsEmployeesImplCopyWith<$Res>
    implements $BookDetailsEmployeesCopyWith<$Res> {
  factory _$$BookDetailsEmployeesImplCopyWith(_$BookDetailsEmployeesImpl value,
          $Res Function(_$BookDetailsEmployeesImpl) then) =
      __$$BookDetailsEmployeesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name,
      @JsonKey(name: "photo") String? photo,
      @JsonKey(name: "photo_url") String? photoUrl});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$BookDetailsEmployeesImplCopyWithImpl<$Res>
    extends _$BookDetailsEmployeesCopyWithImpl<$Res, _$BookDetailsEmployeesImpl>
    implements _$$BookDetailsEmployeesImplCopyWith<$Res> {
  __$$BookDetailsEmployeesImplCopyWithImpl(_$BookDetailsEmployeesImpl _value,
      $Res Function(_$BookDetailsEmployeesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? photo = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(_$BookDetailsEmployeesImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BookDetailsEmployeesImpl implements _BookDetailsEmployees {
  const _$BookDetailsEmployeesImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "photo") this.photo,
      @JsonKey(name: "photo_url") this.photoUrl});

  factory _$BookDetailsEmployeesImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookDetailsEmployeesImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "name")
  final LocalizationModel? name;
  @override
  @JsonKey(name: "photo")
  final String? photo;
  @override
  @JsonKey(name: "photo_url")
  final String? photoUrl;

  @override
  String toString() {
    return 'BookDetailsEmployees(id: $id, name: $name, photo: $photo, photoUrl: $photoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookDetailsEmployeesImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, photo, photoUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BookDetailsEmployeesImplCopyWith<_$BookDetailsEmployeesImpl>
      get copyWith =>
          __$$BookDetailsEmployeesImplCopyWithImpl<_$BookDetailsEmployeesImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookDetailsEmployeesImplToJson(
      this,
    );
  }
}

abstract class _BookDetailsEmployees implements BookDetailsEmployees {
  const factory _BookDetailsEmployees(
          {@JsonKey(name: "id") final int? id,
          @JsonKey(name: "name") final LocalizationModel? name,
          @JsonKey(name: "photo") final String? photo,
          @JsonKey(name: "photo_url") final String? photoUrl}) =
      _$BookDetailsEmployeesImpl;

  factory _BookDetailsEmployees.fromJson(Map<String, dynamic> json) =
      _$BookDetailsEmployeesImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "name")
  LocalizationModel? get name;
  @override
  @JsonKey(name: "photo")
  String? get photo;
  @override
  @JsonKey(name: "photo_url")
  String? get photoUrl;
  @override
  @JsonKey(ignore: true)
  _$$BookDetailsEmployeesImplCopyWith<_$BookDetailsEmployeesImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BookDetailsServices _$BookDetailsServicesFromJson(Map<String, dynamic> json) {
  return _BookDetailsServices.fromJson(json);
}

/// @nodoc
mixin _$BookDetailsServices {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  LocalizationModel? get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BookDetailsServicesCopyWith<BookDetailsServices> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookDetailsServicesCopyWith<$Res> {
  factory $BookDetailsServicesCopyWith(
          BookDetailsServices value, $Res Function(BookDetailsServices) then) =
      _$BookDetailsServicesCopyWithImpl<$Res, BookDetailsServices>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$BookDetailsServicesCopyWithImpl<$Res, $Val extends BookDetailsServices>
    implements $BookDetailsServicesCopyWith<$Res> {
  _$BookDetailsServicesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocalizationModelCopyWith<$Res>? get name {
    if (_value.name == null) {
      return null;
    }

    return $LocalizationModelCopyWith<$Res>(_value.name!, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BookDetailsServicesImplCopyWith<$Res>
    implements $BookDetailsServicesCopyWith<$Res> {
  factory _$$BookDetailsServicesImplCopyWith(_$BookDetailsServicesImpl value,
          $Res Function(_$BookDetailsServicesImpl) then) =
      __$$BookDetailsServicesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "name") LocalizationModel? name});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$BookDetailsServicesImplCopyWithImpl<$Res>
    extends _$BookDetailsServicesCopyWithImpl<$Res, _$BookDetailsServicesImpl>
    implements _$$BookDetailsServicesImplCopyWith<$Res> {
  __$$BookDetailsServicesImplCopyWithImpl(_$BookDetailsServicesImpl _value,
      $Res Function(_$BookDetailsServicesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_$BookDetailsServicesImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BookDetailsServicesImpl implements _BookDetailsServices {
  const _$BookDetailsServicesImpl(
      {@JsonKey(name: "id") this.id, @JsonKey(name: "name") this.name});

  factory _$BookDetailsServicesImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookDetailsServicesImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "name")
  final LocalizationModel? name;

  @override
  String toString() {
    return 'BookDetailsServices(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookDetailsServicesImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BookDetailsServicesImplCopyWith<_$BookDetailsServicesImpl> get copyWith =>
      __$$BookDetailsServicesImplCopyWithImpl<_$BookDetailsServicesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookDetailsServicesImplToJson(
      this,
    );
  }
}

abstract class _BookDetailsServices implements BookDetailsServices {
  const factory _BookDetailsServices(
          {@JsonKey(name: "id") final int? id,
          @JsonKey(name: "name") final LocalizationModel? name}) =
      _$BookDetailsServicesImpl;

  factory _BookDetailsServices.fromJson(Map<String, dynamic> json) =
      _$BookDetailsServicesImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "name")
  LocalizationModel? get name;
  @override
  @JsonKey(ignore: true)
  _$$BookDetailsServicesImplCopyWith<_$BookDetailsServicesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
