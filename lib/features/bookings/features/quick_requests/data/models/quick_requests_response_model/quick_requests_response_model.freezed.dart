// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_requests_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickRequestsResponseModel _$QuickRequestsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestsResponseModel {
// required bool status,
// required String code,
  String? get message => throw _privateConstructorUsedError;
  QuickRequestsDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestsResponseModelCopyWith<QuickRequestsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestsResponseModelCopyWith<$Res> {
  factory $QuickRequestsResponseModelCopyWith(QuickRequestsResponseModel value,
          $Res Function(QuickRequestsResponseModel) then) =
      _$QuickRequestsResponseModelCopyWithImpl<$Res,
          QuickRequestsResponseModel>;
  @useResult
  $Res call({String? message, QuickRequestsDataModel? data});

  $QuickRequestsDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuickRequestsResponseModelCopyWithImpl<$Res,
        $Val extends QuickRequestsResponseModel>
    implements $QuickRequestsResponseModelCopyWith<$Res> {
  _$QuickRequestsResponseModelCopyWithImpl(this._value, this._then);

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
              as QuickRequestsDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestsDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuickRequestsDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRequestsResponseModelImplCopyWith<$Res>
    implements $QuickRequestsResponseModelCopyWith<$Res> {
  factory _$$QuickRequestsResponseModelImplCopyWith(
          _$QuickRequestsResponseModelImpl value,
          $Res Function(_$QuickRequestsResponseModelImpl) then) =
      __$$QuickRequestsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, QuickRequestsDataModel? data});

  @override
  $QuickRequestsDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuickRequestsResponseModelImplCopyWithImpl<$Res>
    extends _$QuickRequestsResponseModelCopyWithImpl<$Res,
        _$QuickRequestsResponseModelImpl>
    implements _$$QuickRequestsResponseModelImplCopyWith<$Res> {
  __$$QuickRequestsResponseModelImplCopyWithImpl(
      _$QuickRequestsResponseModelImpl _value,
      $Res Function(_$QuickRequestsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$QuickRequestsResponseModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuickRequestsDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestsResponseModelImpl implements _QuickRequestsResponseModel {
  const _$QuickRequestsResponseModelImpl({this.message, this.data});

  factory _$QuickRequestsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$QuickRequestsResponseModelImplFromJson(json);

// required bool status,
// required String code,
  @override
  final String? message;
  @override
  final QuickRequestsDataModel? data;

  @override
  String toString() {
    return 'QuickRequestsResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestsResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestsResponseModelImplCopyWith<_$QuickRequestsResponseModelImpl>
      get copyWith => __$$QuickRequestsResponseModelImplCopyWithImpl<
          _$QuickRequestsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestsResponseModel
    implements QuickRequestsResponseModel {
  const factory _QuickRequestsResponseModel(
      {final String? message,
      final QuickRequestsDataModel? data}) = _$QuickRequestsResponseModelImpl;

  factory _QuickRequestsResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestsResponseModelImpl.fromJson;

  @override // required bool status,
// required String code,
  String? get message;
  @override
  QuickRequestsDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestsResponseModelImplCopyWith<_$QuickRequestsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickRequestsDataModel _$QuickRequestsDataModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestsDataModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestsDataModel {
  @JsonKey(fromJson: parseQuickRequestRows)
  List<QuickRequestModel?>? get requests => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestsDataModelCopyWith<QuickRequestsDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestsDataModelCopyWith<$Res> {
  factory $QuickRequestsDataModelCopyWith(QuickRequestsDataModel value,
          $Res Function(QuickRequestsDataModel) then) =
      _$QuickRequestsDataModelCopyWithImpl<$Res, QuickRequestsDataModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseQuickRequestRows)
      List<QuickRequestModel?>? requests});
}

/// @nodoc
class _$QuickRequestsDataModelCopyWithImpl<$Res,
        $Val extends QuickRequestsDataModel>
    implements $QuickRequestsDataModelCopyWith<$Res> {
  _$QuickRequestsDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requests = freezed,
  }) {
    return _then(_value.copyWith(
      requests: freezed == requests
          ? _value.requests
          : requests // ignore: cast_nullable_to_non_nullable
              as List<QuickRequestModel?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickRequestsDataModelImplCopyWith<$Res>
    implements $QuickRequestsDataModelCopyWith<$Res> {
  factory _$$QuickRequestsDataModelImplCopyWith(
          _$QuickRequestsDataModelImpl value,
          $Res Function(_$QuickRequestsDataModelImpl) then) =
      __$$QuickRequestsDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseQuickRequestRows)
      List<QuickRequestModel?>? requests});
}

/// @nodoc
class __$$QuickRequestsDataModelImplCopyWithImpl<$Res>
    extends _$QuickRequestsDataModelCopyWithImpl<$Res,
        _$QuickRequestsDataModelImpl>
    implements _$$QuickRequestsDataModelImplCopyWith<$Res> {
  __$$QuickRequestsDataModelImplCopyWithImpl(
      _$QuickRequestsDataModelImpl _value,
      $Res Function(_$QuickRequestsDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requests = freezed,
  }) {
    return _then(_$QuickRequestsDataModelImpl(
      requests: freezed == requests
          ? _value._requests
          : requests // ignore: cast_nullable_to_non_nullable
              as List<QuickRequestModel?>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestsDataModelImpl implements _QuickRequestsDataModel {
  const _$QuickRequestsDataModelImpl(
      {@JsonKey(fromJson: parseQuickRequestRows)
      final List<QuickRequestModel?>? requests})
      : _requests = requests;

  factory _$QuickRequestsDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestsDataModelImplFromJson(json);

  final List<QuickRequestModel?>? _requests;
  @override
  @JsonKey(fromJson: parseQuickRequestRows)
  List<QuickRequestModel?>? get requests {
    final value = _requests;
    if (value == null) return null;
    if (_requests is EqualUnmodifiableListView) return _requests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'QuickRequestsDataModel(requests: $requests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestsDataModelImpl &&
            const DeepCollectionEquality().equals(other._requests, _requests));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_requests));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestsDataModelImplCopyWith<_$QuickRequestsDataModelImpl>
      get copyWith => __$$QuickRequestsDataModelImplCopyWithImpl<
          _$QuickRequestsDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestsDataModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestsDataModel implements QuickRequestsDataModel {
  const factory _QuickRequestsDataModel(
      {@JsonKey(fromJson: parseQuickRequestRows)
      final List<QuickRequestModel?>? requests}) = _$QuickRequestsDataModelImpl;

  factory _QuickRequestsDataModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestsDataModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseQuickRequestRows)
  List<QuickRequestModel?>? get requests;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestsDataModelImplCopyWith<_$QuickRequestsDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickRequestModel _$QuickRequestModelFromJson(Map<String, dynamic> json) {
  return _QuickRequestModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestModel {
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_at')
  String? get serviceAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleInt)
  int? get duration => throw _privateConstructorUsedError;
  QuickRequestCategoryModel? get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'window_start')
  QuickRequestTimeModel? get windowStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'window_end')
  QuickRequestTimeModel? get windowEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  QuickRequestTimeModel? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
  int? get secondsLeft => throw _privateConstructorUsedError;
  @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
  int? get offersCount => throw _privateConstructorUsedError;
  String? get neighborhood => throw _privateConstructorUsedError;
  @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
  double? get distanceKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'my_offer')
  QuickRequestOfferModel? get myOffer => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_price')
  bool? get canPrice => throw _privateConstructorUsedError;
  QuickCustomerModel? get customer => throw _privateConstructorUsedError;
  QuickMapPointModel? get map => throw _privateConstructorUsedError;
  @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
  int? get rivalsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'selected_offer')
  QuickRequestOfferModel? get selectedOffer =>
      throw _privateConstructorUsedError;
  QuickRequestPricingModel? get pricing => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  int? get orderId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestModelCopyWith<QuickRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestModelCopyWith<$Res> {
  factory $QuickRequestModelCopyWith(
          QuickRequestModel value, $Res Function(QuickRequestModel) then) =
      _$QuickRequestModelCopyWithImpl<$Res, QuickRequestModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      String? status,
      @JsonKey(name: 'service_at') String? serviceAt,
      @JsonKey(fromJson: parseFlexibleInt) int? duration,
      QuickRequestCategoryModel? category,
      @JsonKey(name: 'window_start') QuickRequestTimeModel? windowStart,
      @JsonKey(name: 'window_end') QuickRequestTimeModel? windowEnd,
      @JsonKey(name: 'expires_at') QuickRequestTimeModel? expiresAt,
      @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
      int? secondsLeft,
      @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
      int? offersCount,
      String? neighborhood,
      @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
      double? distanceKm,
      @JsonKey(name: 'my_offer') QuickRequestOfferModel? myOffer,
      @JsonKey(name: 'can_price') bool? canPrice,
      QuickCustomerModel? customer,
      QuickMapPointModel? map,
      @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
      int? rivalsCount,
      @JsonKey(name: 'selected_offer') QuickRequestOfferModel? selectedOffer,
      QuickRequestPricingModel? pricing,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) int? orderId});

  $QuickRequestCategoryModelCopyWith<$Res>? get category;
  $QuickRequestTimeModelCopyWith<$Res>? get windowStart;
  $QuickRequestTimeModelCopyWith<$Res>? get windowEnd;
  $QuickRequestTimeModelCopyWith<$Res>? get expiresAt;
  $QuickRequestOfferModelCopyWith<$Res>? get myOffer;
  $QuickCustomerModelCopyWith<$Res>? get customer;
  $QuickMapPointModelCopyWith<$Res>? get map;
  $QuickRequestOfferModelCopyWith<$Res>? get selectedOffer;
  $QuickRequestPricingModelCopyWith<$Res>? get pricing;
}

/// @nodoc
class _$QuickRequestModelCopyWithImpl<$Res, $Val extends QuickRequestModel>
    implements $QuickRequestModelCopyWith<$Res> {
  _$QuickRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? serviceAt = freezed,
    Object? duration = freezed,
    Object? category = freezed,
    Object? windowStart = freezed,
    Object? windowEnd = freezed,
    Object? expiresAt = freezed,
    Object? secondsLeft = freezed,
    Object? offersCount = freezed,
    Object? neighborhood = freezed,
    Object? distanceKm = freezed,
    Object? myOffer = freezed,
    Object? canPrice = freezed,
    Object? customer = freezed,
    Object? map = freezed,
    Object? rivalsCount = freezed,
    Object? selectedOffer = freezed,
    Object? pricing = freezed,
    Object? orderId = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceAt: freezed == serviceAt
          ? _value.serviceAt
          : serviceAt // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as QuickRequestCategoryModel?,
      windowStart: freezed == windowStart
          ? _value.windowStart
          : windowStart // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      windowEnd: freezed == windowEnd
          ? _value.windowEnd
          : windowEnd // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      secondsLeft: freezed == secondsLeft
          ? _value.secondsLeft
          : secondsLeft // ignore: cast_nullable_to_non_nullable
              as int?,
      offersCount: freezed == offersCount
          ? _value.offersCount
          : offersCount // ignore: cast_nullable_to_non_nullable
              as int?,
      neighborhood: freezed == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
      myOffer: freezed == myOffer
          ? _value.myOffer
          : myOffer // ignore: cast_nullable_to_non_nullable
              as QuickRequestOfferModel?,
      canPrice: freezed == canPrice
          ? _value.canPrice
          : canPrice // ignore: cast_nullable_to_non_nullable
              as bool?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as QuickCustomerModel?,
      map: freezed == map
          ? _value.map
          : map // ignore: cast_nullable_to_non_nullable
              as QuickMapPointModel?,
      rivalsCount: freezed == rivalsCount
          ? _value.rivalsCount
          : rivalsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedOffer: freezed == selectedOffer
          ? _value.selectedOffer
          : selectedOffer // ignore: cast_nullable_to_non_nullable
              as QuickRequestOfferModel?,
      pricing: freezed == pricing
          ? _value.pricing
          : pricing // ignore: cast_nullable_to_non_nullable
              as QuickRequestPricingModel?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestCategoryModelCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $QuickRequestCategoryModelCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestTimeModelCopyWith<$Res>? get windowStart {
    if (_value.windowStart == null) {
      return null;
    }

    return $QuickRequestTimeModelCopyWith<$Res>(_value.windowStart!, (value) {
      return _then(_value.copyWith(windowStart: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestTimeModelCopyWith<$Res>? get windowEnd {
    if (_value.windowEnd == null) {
      return null;
    }

    return $QuickRequestTimeModelCopyWith<$Res>(_value.windowEnd!, (value) {
      return _then(_value.copyWith(windowEnd: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestTimeModelCopyWith<$Res>? get expiresAt {
    if (_value.expiresAt == null) {
      return null;
    }

    return $QuickRequestTimeModelCopyWith<$Res>(_value.expiresAt!, (value) {
      return _then(_value.copyWith(expiresAt: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestOfferModelCopyWith<$Res>? get myOffer {
    if (_value.myOffer == null) {
      return null;
    }

    return $QuickRequestOfferModelCopyWith<$Res>(_value.myOffer!, (value) {
      return _then(_value.copyWith(myOffer: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickCustomerModelCopyWith<$Res>? get customer {
    if (_value.customer == null) {
      return null;
    }

    return $QuickCustomerModelCopyWith<$Res>(_value.customer!, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickMapPointModelCopyWith<$Res>? get map {
    if (_value.map == null) {
      return null;
    }

    return $QuickMapPointModelCopyWith<$Res>(_value.map!, (value) {
      return _then(_value.copyWith(map: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestOfferModelCopyWith<$Res>? get selectedOffer {
    if (_value.selectedOffer == null) {
      return null;
    }

    return $QuickRequestOfferModelCopyWith<$Res>(_value.selectedOffer!,
        (value) {
      return _then(_value.copyWith(selectedOffer: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestPricingModelCopyWith<$Res>? get pricing {
    if (_value.pricing == null) {
      return null;
    }

    return $QuickRequestPricingModelCopyWith<$Res>(_value.pricing!, (value) {
      return _then(_value.copyWith(pricing: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRequestModelImplCopyWith<$Res>
    implements $QuickRequestModelCopyWith<$Res> {
  factory _$$QuickRequestModelImplCopyWith(_$QuickRequestModelImpl value,
          $Res Function(_$QuickRequestModelImpl) then) =
      __$$QuickRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      String? status,
      @JsonKey(name: 'service_at') String? serviceAt,
      @JsonKey(fromJson: parseFlexibleInt) int? duration,
      QuickRequestCategoryModel? category,
      @JsonKey(name: 'window_start') QuickRequestTimeModel? windowStart,
      @JsonKey(name: 'window_end') QuickRequestTimeModel? windowEnd,
      @JsonKey(name: 'expires_at') QuickRequestTimeModel? expiresAt,
      @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
      int? secondsLeft,
      @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
      int? offersCount,
      String? neighborhood,
      @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
      double? distanceKm,
      @JsonKey(name: 'my_offer') QuickRequestOfferModel? myOffer,
      @JsonKey(name: 'can_price') bool? canPrice,
      QuickCustomerModel? customer,
      QuickMapPointModel? map,
      @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
      int? rivalsCount,
      @JsonKey(name: 'selected_offer') QuickRequestOfferModel? selectedOffer,
      QuickRequestPricingModel? pricing,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) int? orderId});

  @override
  $QuickRequestCategoryModelCopyWith<$Res>? get category;
  @override
  $QuickRequestTimeModelCopyWith<$Res>? get windowStart;
  @override
  $QuickRequestTimeModelCopyWith<$Res>? get windowEnd;
  @override
  $QuickRequestTimeModelCopyWith<$Res>? get expiresAt;
  @override
  $QuickRequestOfferModelCopyWith<$Res>? get myOffer;
  @override
  $QuickCustomerModelCopyWith<$Res>? get customer;
  @override
  $QuickMapPointModelCopyWith<$Res>? get map;
  @override
  $QuickRequestOfferModelCopyWith<$Res>? get selectedOffer;
  @override
  $QuickRequestPricingModelCopyWith<$Res>? get pricing;
}

/// @nodoc
class __$$QuickRequestModelImplCopyWithImpl<$Res>
    extends _$QuickRequestModelCopyWithImpl<$Res, _$QuickRequestModelImpl>
    implements _$$QuickRequestModelImplCopyWith<$Res> {
  __$$QuickRequestModelImplCopyWithImpl(_$QuickRequestModelImpl _value,
      $Res Function(_$QuickRequestModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? serviceAt = freezed,
    Object? duration = freezed,
    Object? category = freezed,
    Object? windowStart = freezed,
    Object? windowEnd = freezed,
    Object? expiresAt = freezed,
    Object? secondsLeft = freezed,
    Object? offersCount = freezed,
    Object? neighborhood = freezed,
    Object? distanceKm = freezed,
    Object? myOffer = freezed,
    Object? canPrice = freezed,
    Object? customer = freezed,
    Object? map = freezed,
    Object? rivalsCount = freezed,
    Object? selectedOffer = freezed,
    Object? pricing = freezed,
    Object? orderId = freezed,
  }) {
    return _then(_$QuickRequestModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceAt: freezed == serviceAt
          ? _value.serviceAt
          : serviceAt // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as QuickRequestCategoryModel?,
      windowStart: freezed == windowStart
          ? _value.windowStart
          : windowStart // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      windowEnd: freezed == windowEnd
          ? _value.windowEnd
          : windowEnd // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      secondsLeft: freezed == secondsLeft
          ? _value.secondsLeft
          : secondsLeft // ignore: cast_nullable_to_non_nullable
              as int?,
      offersCount: freezed == offersCount
          ? _value.offersCount
          : offersCount // ignore: cast_nullable_to_non_nullable
              as int?,
      neighborhood: freezed == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
      myOffer: freezed == myOffer
          ? _value.myOffer
          : myOffer // ignore: cast_nullable_to_non_nullable
              as QuickRequestOfferModel?,
      canPrice: freezed == canPrice
          ? _value.canPrice
          : canPrice // ignore: cast_nullable_to_non_nullable
              as bool?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as QuickCustomerModel?,
      map: freezed == map
          ? _value.map
          : map // ignore: cast_nullable_to_non_nullable
              as QuickMapPointModel?,
      rivalsCount: freezed == rivalsCount
          ? _value.rivalsCount
          : rivalsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedOffer: freezed == selectedOffer
          ? _value.selectedOffer
          : selectedOffer // ignore: cast_nullable_to_non_nullable
              as QuickRequestOfferModel?,
      pricing: freezed == pricing
          ? _value.pricing
          : pricing // ignore: cast_nullable_to_non_nullable
              as QuickRequestPricingModel?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestModelImpl implements _QuickRequestModel {
  const _$QuickRequestModelImpl(
      {@JsonKey(fromJson: parseFlexibleInt) this.id,
      this.status,
      @JsonKey(name: 'service_at') this.serviceAt,
      @JsonKey(fromJson: parseFlexibleInt) this.duration,
      this.category,
      @JsonKey(name: 'window_start') this.windowStart,
      @JsonKey(name: 'window_end') this.windowEnd,
      @JsonKey(name: 'expires_at') this.expiresAt,
      @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
      this.secondsLeft,
      @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
      this.offersCount,
      this.neighborhood,
      @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
      this.distanceKm,
      @JsonKey(name: 'my_offer') this.myOffer,
      @JsonKey(name: 'can_price') this.canPrice,
      this.customer,
      this.map,
      @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
      this.rivalsCount,
      @JsonKey(name: 'selected_offer') this.selectedOffer,
      this.pricing,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt) this.orderId});

  factory _$QuickRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? id;
  @override
  final String? status;
  @override
  @JsonKey(name: 'service_at')
  final String? serviceAt;
  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? duration;
  @override
  final QuickRequestCategoryModel? category;
  @override
  @JsonKey(name: 'window_start')
  final QuickRequestTimeModel? windowStart;
  @override
  @JsonKey(name: 'window_end')
  final QuickRequestTimeModel? windowEnd;
  @override
  @JsonKey(name: 'expires_at')
  final QuickRequestTimeModel? expiresAt;
  @override
  @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
  final int? secondsLeft;
  @override
  @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
  final int? offersCount;
  @override
  final String? neighborhood;
  @override
  @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
  final double? distanceKm;
  @override
  @JsonKey(name: 'my_offer')
  final QuickRequestOfferModel? myOffer;
  @override
  @JsonKey(name: 'can_price')
  final bool? canPrice;
  @override
  final QuickCustomerModel? customer;
  @override
  final QuickMapPointModel? map;
  @override
  @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
  final int? rivalsCount;
  @override
  @JsonKey(name: 'selected_offer')
  final QuickRequestOfferModel? selectedOffer;
  @override
  final QuickRequestPricingModel? pricing;
  @override
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  final int? orderId;

  @override
  String toString() {
    return 'QuickRequestModel(id: $id, status: $status, serviceAt: $serviceAt, duration: $duration, category: $category, windowStart: $windowStart, windowEnd: $windowEnd, expiresAt: $expiresAt, secondsLeft: $secondsLeft, offersCount: $offersCount, neighborhood: $neighborhood, distanceKm: $distanceKm, myOffer: $myOffer, canPrice: $canPrice, customer: $customer, map: $map, rivalsCount: $rivalsCount, selectedOffer: $selectedOffer, pricing: $pricing, orderId: $orderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.serviceAt, serviceAt) ||
                other.serviceAt == serviceAt) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.windowStart, windowStart) ||
                other.windowStart == windowStart) &&
            (identical(other.windowEnd, windowEnd) ||
                other.windowEnd == windowEnd) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.secondsLeft, secondsLeft) ||
                other.secondsLeft == secondsLeft) &&
            (identical(other.offersCount, offersCount) ||
                other.offersCount == offersCount) &&
            (identical(other.neighborhood, neighborhood) ||
                other.neighborhood == neighborhood) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm) &&
            (identical(other.myOffer, myOffer) || other.myOffer == myOffer) &&
            (identical(other.canPrice, canPrice) ||
                other.canPrice == canPrice) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.map, map) || other.map == map) &&
            (identical(other.rivalsCount, rivalsCount) ||
                other.rivalsCount == rivalsCount) &&
            (identical(other.selectedOffer, selectedOffer) ||
                other.selectedOffer == selectedOffer) &&
            (identical(other.pricing, pricing) || other.pricing == pricing) &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        status,
        serviceAt,
        duration,
        category,
        windowStart,
        windowEnd,
        expiresAt,
        secondsLeft,
        offersCount,
        neighborhood,
        distanceKm,
        myOffer,
        canPrice,
        customer,
        map,
        rivalsCount,
        selectedOffer,
        pricing,
        orderId
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestModelImplCopyWith<_$QuickRequestModelImpl> get copyWith =>
      __$$QuickRequestModelImplCopyWithImpl<_$QuickRequestModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestModel implements QuickRequestModel {
  const factory _QuickRequestModel(
      {@JsonKey(fromJson: parseFlexibleInt) final int? id,
      final String? status,
      @JsonKey(name: 'service_at') final String? serviceAt,
      @JsonKey(fromJson: parseFlexibleInt) final int? duration,
      final QuickRequestCategoryModel? category,
      @JsonKey(name: 'window_start') final QuickRequestTimeModel? windowStart,
      @JsonKey(name: 'window_end') final QuickRequestTimeModel? windowEnd,
      @JsonKey(name: 'expires_at') final QuickRequestTimeModel? expiresAt,
      @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
      final int? secondsLeft,
      @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
      final int? offersCount,
      final String? neighborhood,
      @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
      final double? distanceKm,
      @JsonKey(name: 'my_offer') final QuickRequestOfferModel? myOffer,
      @JsonKey(name: 'can_price') final bool? canPrice,
      final QuickCustomerModel? customer,
      final QuickMapPointModel? map,
      @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
      final int? rivalsCount,
      @JsonKey(name: 'selected_offer')
      final QuickRequestOfferModel? selectedOffer,
      final QuickRequestPricingModel? pricing,
      @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
      final int? orderId}) = _$QuickRequestModelImpl;

  factory _QuickRequestModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id;
  @override
  String? get status;
  @override
  @JsonKey(name: 'service_at')
  String? get serviceAt;
  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get duration;
  @override
  QuickRequestCategoryModel? get category;
  @override
  @JsonKey(name: 'window_start')
  QuickRequestTimeModel? get windowStart;
  @override
  @JsonKey(name: 'window_end')
  QuickRequestTimeModel? get windowEnd;
  @override
  @JsonKey(name: 'expires_at')
  QuickRequestTimeModel? get expiresAt;
  @override
  @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
  int? get secondsLeft;
  @override
  @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
  int? get offersCount;
  @override
  String? get neighborhood;
  @override
  @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
  double? get distanceKm;
  @override
  @JsonKey(name: 'my_offer')
  QuickRequestOfferModel? get myOffer;
  @override
  @JsonKey(name: 'can_price')
  bool? get canPrice;
  @override
  QuickCustomerModel? get customer;
  @override
  QuickMapPointModel? get map;
  @override
  @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
  int? get rivalsCount;
  @override
  @JsonKey(name: 'selected_offer')
  QuickRequestOfferModel? get selectedOffer;
  @override
  QuickRequestPricingModel? get pricing;
  @override
  @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
  int? get orderId;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestModelImplCopyWith<_$QuickRequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuickRequestCategoryModel _$QuickRequestCategoryModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestCategoryModel {
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id => throw _privateConstructorUsedError;
  LocalizationModel? get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestCategoryModelCopyWith<QuickRequestCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestCategoryModelCopyWith<$Res> {
  factory $QuickRequestCategoryModelCopyWith(QuickRequestCategoryModel value,
          $Res Function(QuickRequestCategoryModel) then) =
      _$QuickRequestCategoryModelCopyWithImpl<$Res, QuickRequestCategoryModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id, LocalizationModel? name});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$QuickRequestCategoryModelCopyWithImpl<$Res,
        $Val extends QuickRequestCategoryModel>
    implements $QuickRequestCategoryModelCopyWith<$Res> {
  _$QuickRequestCategoryModelCopyWithImpl(this._value, this._then);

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
abstract class _$$QuickRequestCategoryModelImplCopyWith<$Res>
    implements $QuickRequestCategoryModelCopyWith<$Res> {
  factory _$$QuickRequestCategoryModelImplCopyWith(
          _$QuickRequestCategoryModelImpl value,
          $Res Function(_$QuickRequestCategoryModelImpl) then) =
      __$$QuickRequestCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id, LocalizationModel? name});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$QuickRequestCategoryModelImplCopyWithImpl<$Res>
    extends _$QuickRequestCategoryModelCopyWithImpl<$Res,
        _$QuickRequestCategoryModelImpl>
    implements _$$QuickRequestCategoryModelImplCopyWith<$Res> {
  __$$QuickRequestCategoryModelImplCopyWithImpl(
      _$QuickRequestCategoryModelImpl _value,
      $Res Function(_$QuickRequestCategoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_$QuickRequestCategoryModelImpl(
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
class _$QuickRequestCategoryModelImpl implements _QuickRequestCategoryModel {
  const _$QuickRequestCategoryModelImpl(
      {@JsonKey(fromJson: parseFlexibleInt) this.id, this.name});

  factory _$QuickRequestCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestCategoryModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? id;
  @override
  final LocalizationModel? name;

  @override
  String toString() {
    return 'QuickRequestCategoryModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestCategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestCategoryModelImplCopyWith<_$QuickRequestCategoryModelImpl>
      get copyWith => __$$QuickRequestCategoryModelImplCopyWithImpl<
          _$QuickRequestCategoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestCategoryModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestCategoryModel implements QuickRequestCategoryModel {
  const factory _QuickRequestCategoryModel(
      {@JsonKey(fromJson: parseFlexibleInt) final int? id,
      final LocalizationModel? name}) = _$QuickRequestCategoryModelImpl;

  factory _QuickRequestCategoryModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestCategoryModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id;
  @override
  LocalizationModel? get name;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestCategoryModelImplCopyWith<_$QuickRequestCategoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickRequestTimeModel _$QuickRequestTimeModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestTimeModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestTimeModel {
  String? get date => throw _privateConstructorUsedError;
  String? get time => throw _privateConstructorUsedError;
  String? get iso => throw _privateConstructorUsedError;
  String? get datetime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestTimeModelCopyWith<QuickRequestTimeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestTimeModelCopyWith<$Res> {
  factory $QuickRequestTimeModelCopyWith(QuickRequestTimeModel value,
          $Res Function(QuickRequestTimeModel) then) =
      _$QuickRequestTimeModelCopyWithImpl<$Res, QuickRequestTimeModel>;
  @useResult
  $Res call({String? date, String? time, String? iso, String? datetime});
}

/// @nodoc
class _$QuickRequestTimeModelCopyWithImpl<$Res,
        $Val extends QuickRequestTimeModel>
    implements $QuickRequestTimeModelCopyWith<$Res> {
  _$QuickRequestTimeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? time = freezed,
    Object? iso = freezed,
    Object? datetime = freezed,
  }) {
    return _then(_value.copyWith(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      iso: freezed == iso
          ? _value.iso
          : iso // ignore: cast_nullable_to_non_nullable
              as String?,
      datetime: freezed == datetime
          ? _value.datetime
          : datetime // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickRequestTimeModelImplCopyWith<$Res>
    implements $QuickRequestTimeModelCopyWith<$Res> {
  factory _$$QuickRequestTimeModelImplCopyWith(
          _$QuickRequestTimeModelImpl value,
          $Res Function(_$QuickRequestTimeModelImpl) then) =
      __$$QuickRequestTimeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? date, String? time, String? iso, String? datetime});
}

/// @nodoc
class __$$QuickRequestTimeModelImplCopyWithImpl<$Res>
    extends _$QuickRequestTimeModelCopyWithImpl<$Res,
        _$QuickRequestTimeModelImpl>
    implements _$$QuickRequestTimeModelImplCopyWith<$Res> {
  __$$QuickRequestTimeModelImplCopyWithImpl(_$QuickRequestTimeModelImpl _value,
      $Res Function(_$QuickRequestTimeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? time = freezed,
    Object? iso = freezed,
    Object? datetime = freezed,
  }) {
    return _then(_$QuickRequestTimeModelImpl(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      iso: freezed == iso
          ? _value.iso
          : iso // ignore: cast_nullable_to_non_nullable
              as String?,
      datetime: freezed == datetime
          ? _value.datetime
          : datetime // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestTimeModelImpl implements _QuickRequestTimeModel {
  const _$QuickRequestTimeModelImpl(
      {this.date, this.time, this.iso, this.datetime});

  factory _$QuickRequestTimeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestTimeModelImplFromJson(json);

  @override
  final String? date;
  @override
  final String? time;
  @override
  final String? iso;
  @override
  final String? datetime;

  @override
  String toString() {
    return 'QuickRequestTimeModel(date: $date, time: $time, iso: $iso, datetime: $datetime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestTimeModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.iso, iso) || other.iso == iso) &&
            (identical(other.datetime, datetime) ||
                other.datetime == datetime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, date, time, iso, datetime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestTimeModelImplCopyWith<_$QuickRequestTimeModelImpl>
      get copyWith => __$$QuickRequestTimeModelImplCopyWithImpl<
          _$QuickRequestTimeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestTimeModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestTimeModel implements QuickRequestTimeModel {
  const factory _QuickRequestTimeModel(
      {final String? date,
      final String? time,
      final String? iso,
      final String? datetime}) = _$QuickRequestTimeModelImpl;

  factory _QuickRequestTimeModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestTimeModelImpl.fromJson;

  @override
  String? get date;
  @override
  String? get time;
  @override
  String? get iso;
  @override
  String? get datetime;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestTimeModelImplCopyWith<_$QuickRequestTimeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickRequestOfferModel _$QuickRequestOfferModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestOfferModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestOfferModel {
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
  double? get commissionRate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get commission => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get net => throw _privateConstructorUsedError;
  SpecialistModel? get specialist => throw _privateConstructorUsedError;
  @JsonKey(name: 'starts_at')
  QuickRequestTimeModel? get startsAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'ends_at')
  QuickRequestTimeModel? get endsAt => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestOfferModelCopyWith<QuickRequestOfferModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestOfferModelCopyWith<$Res> {
  factory $QuickRequestOfferModelCopyWith(QuickRequestOfferModel value,
          $Res Function(QuickRequestOfferModel) then) =
      _$QuickRequestOfferModelCopyWithImpl<$Res, QuickRequestOfferModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      @JsonKey(fromJson: parseFlexibleDouble) double? price,
      @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
      double? commissionRate,
      @JsonKey(fromJson: parseFlexibleDouble) double? commission,
      @JsonKey(fromJson: parseFlexibleDouble) double? net,
      SpecialistModel? specialist,
      @JsonKey(name: 'starts_at') QuickRequestTimeModel? startsAt,
      @JsonKey(name: 'ends_at') QuickRequestTimeModel? endsAt,
      String? status});

  $SpecialistModelCopyWith<$Res>? get specialist;
  $QuickRequestTimeModelCopyWith<$Res>? get startsAt;
  $QuickRequestTimeModelCopyWith<$Res>? get endsAt;
}

/// @nodoc
class _$QuickRequestOfferModelCopyWithImpl<$Res,
        $Val extends QuickRequestOfferModel>
    implements $QuickRequestOfferModelCopyWith<$Res> {
  _$QuickRequestOfferModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? price = freezed,
    Object? commissionRate = freezed,
    Object? commission = freezed,
    Object? net = freezed,
    Object? specialist = freezed,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      commissionRate: freezed == commissionRate
          ? _value.commissionRate
          : commissionRate // ignore: cast_nullable_to_non_nullable
              as double?,
      commission: freezed == commission
          ? _value.commission
          : commission // ignore: cast_nullable_to_non_nullable
              as double?,
      net: freezed == net
          ? _value.net
          : net // ignore: cast_nullable_to_non_nullable
              as double?,
      specialist: freezed == specialist
          ? _value.specialist
          : specialist // ignore: cast_nullable_to_non_nullable
              as SpecialistModel?,
      startsAt: freezed == startsAt
          ? _value.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      endsAt: freezed == endsAt
          ? _value.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SpecialistModelCopyWith<$Res>? get specialist {
    if (_value.specialist == null) {
      return null;
    }

    return $SpecialistModelCopyWith<$Res>(_value.specialist!, (value) {
      return _then(_value.copyWith(specialist: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestTimeModelCopyWith<$Res>? get startsAt {
    if (_value.startsAt == null) {
      return null;
    }

    return $QuickRequestTimeModelCopyWith<$Res>(_value.startsAt!, (value) {
      return _then(_value.copyWith(startsAt: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $QuickRequestTimeModelCopyWith<$Res>? get endsAt {
    if (_value.endsAt == null) {
      return null;
    }

    return $QuickRequestTimeModelCopyWith<$Res>(_value.endsAt!, (value) {
      return _then(_value.copyWith(endsAt: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuickRequestOfferModelImplCopyWith<$Res>
    implements $QuickRequestOfferModelCopyWith<$Res> {
  factory _$$QuickRequestOfferModelImplCopyWith(
          _$QuickRequestOfferModelImpl value,
          $Res Function(_$QuickRequestOfferModelImpl) then) =
      __$$QuickRequestOfferModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      @JsonKey(fromJson: parseFlexibleDouble) double? price,
      @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
      double? commissionRate,
      @JsonKey(fromJson: parseFlexibleDouble) double? commission,
      @JsonKey(fromJson: parseFlexibleDouble) double? net,
      SpecialistModel? specialist,
      @JsonKey(name: 'starts_at') QuickRequestTimeModel? startsAt,
      @JsonKey(name: 'ends_at') QuickRequestTimeModel? endsAt,
      String? status});

  @override
  $SpecialistModelCopyWith<$Res>? get specialist;
  @override
  $QuickRequestTimeModelCopyWith<$Res>? get startsAt;
  @override
  $QuickRequestTimeModelCopyWith<$Res>? get endsAt;
}

/// @nodoc
class __$$QuickRequestOfferModelImplCopyWithImpl<$Res>
    extends _$QuickRequestOfferModelCopyWithImpl<$Res,
        _$QuickRequestOfferModelImpl>
    implements _$$QuickRequestOfferModelImplCopyWith<$Res> {
  __$$QuickRequestOfferModelImplCopyWithImpl(
      _$QuickRequestOfferModelImpl _value,
      $Res Function(_$QuickRequestOfferModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? price = freezed,
    Object? commissionRate = freezed,
    Object? commission = freezed,
    Object? net = freezed,
    Object? specialist = freezed,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_$QuickRequestOfferModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      commissionRate: freezed == commissionRate
          ? _value.commissionRate
          : commissionRate // ignore: cast_nullable_to_non_nullable
              as double?,
      commission: freezed == commission
          ? _value.commission
          : commission // ignore: cast_nullable_to_non_nullable
              as double?,
      net: freezed == net
          ? _value.net
          : net // ignore: cast_nullable_to_non_nullable
              as double?,
      specialist: freezed == specialist
          ? _value.specialist
          : specialist // ignore: cast_nullable_to_non_nullable
              as SpecialistModel?,
      startsAt: freezed == startsAt
          ? _value.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      endsAt: freezed == endsAt
          ? _value.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as QuickRequestTimeModel?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestOfferModelImpl implements _QuickRequestOfferModel {
  const _$QuickRequestOfferModelImpl(
      {@JsonKey(fromJson: parseFlexibleInt) this.id,
      @JsonKey(fromJson: parseFlexibleDouble) this.price,
      @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
      this.commissionRate,
      @JsonKey(fromJson: parseFlexibleDouble) this.commission,
      @JsonKey(fromJson: parseFlexibleDouble) this.net,
      this.specialist,
      @JsonKey(name: 'starts_at') this.startsAt,
      @JsonKey(name: 'ends_at') this.endsAt,
      this.status});

  factory _$QuickRequestOfferModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestOfferModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? id;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? price;
  @override
  @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
  final double? commissionRate;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? commission;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? net;
  @override
  final SpecialistModel? specialist;
  @override
  @JsonKey(name: 'starts_at')
  final QuickRequestTimeModel? startsAt;
  @override
  @JsonKey(name: 'ends_at')
  final QuickRequestTimeModel? endsAt;
  @override
  final String? status;

  @override
  String toString() {
    return 'QuickRequestOfferModel(id: $id, price: $price, commissionRate: $commissionRate, commission: $commission, net: $net, specialist: $specialist, startsAt: $startsAt, endsAt: $endsAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestOfferModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.commissionRate, commissionRate) ||
                other.commissionRate == commissionRate) &&
            (identical(other.commission, commission) ||
                other.commission == commission) &&
            (identical(other.net, net) || other.net == net) &&
            (identical(other.specialist, specialist) ||
                other.specialist == specialist) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, price, commissionRate,
      commission, net, specialist, startsAt, endsAt, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestOfferModelImplCopyWith<_$QuickRequestOfferModelImpl>
      get copyWith => __$$QuickRequestOfferModelImplCopyWithImpl<
          _$QuickRequestOfferModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestOfferModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestOfferModel implements QuickRequestOfferModel {
  const factory _QuickRequestOfferModel(
      {@JsonKey(fromJson: parseFlexibleInt) final int? id,
      @JsonKey(fromJson: parseFlexibleDouble) final double? price,
      @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
      final double? commissionRate,
      @JsonKey(fromJson: parseFlexibleDouble) final double? commission,
      @JsonKey(fromJson: parseFlexibleDouble) final double? net,
      final SpecialistModel? specialist,
      @JsonKey(name: 'starts_at') final QuickRequestTimeModel? startsAt,
      @JsonKey(name: 'ends_at') final QuickRequestTimeModel? endsAt,
      final String? status}) = _$QuickRequestOfferModelImpl;

  factory _QuickRequestOfferModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestOfferModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get price;
  @override
  @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
  double? get commissionRate;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get commission;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get net;
  @override
  SpecialistModel? get specialist;
  @override
  @JsonKey(name: 'starts_at')
  QuickRequestTimeModel? get startsAt;
  @override
  @JsonKey(name: 'ends_at')
  QuickRequestTimeModel? get endsAt;
  @override
  String? get status;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestOfferModelImplCopyWith<_$QuickRequestOfferModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SpecialistModel _$SpecialistModelFromJson(Map<String, dynamic> json) {
  return _SpecialistModel.fromJson(json);
}

/// @nodoc
mixin _$SpecialistModel {
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id => throw _privateConstructorUsedError;
  LocalizationModel? get name => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get photo => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get rating => throw _privateConstructorUsedError;
  @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
  int? get ratingCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SpecialistModelCopyWith<SpecialistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpecialistModelCopyWith<$Res> {
  factory $SpecialistModelCopyWith(
          SpecialistModel value, $Res Function(SpecialistModel) then) =
      _$SpecialistModelCopyWithImpl<$Res, SpecialistModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      LocalizationModel? name,
      String? gender,
      String? photo,
      @JsonKey(fromJson: parseFlexibleDouble) double? rating,
      @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
      int? ratingCount});

  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class _$SpecialistModelCopyWithImpl<$Res, $Val extends SpecialistModel>
    implements $SpecialistModelCopyWith<$Res> {
  _$SpecialistModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? gender = freezed,
    Object? photo = freezed,
    Object? rating = freezed,
    Object? ratingCount = freezed,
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
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double?,
      ratingCount: freezed == ratingCount
          ? _value.ratingCount
          : ratingCount // ignore: cast_nullable_to_non_nullable
              as int?,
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
abstract class _$$SpecialistModelImplCopyWith<$Res>
    implements $SpecialistModelCopyWith<$Res> {
  factory _$$SpecialistModelImplCopyWith(_$SpecialistModelImpl value,
          $Res Function(_$SpecialistModelImpl) then) =
      __$$SpecialistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleInt) int? id,
      LocalizationModel? name,
      String? gender,
      String? photo,
      @JsonKey(fromJson: parseFlexibleDouble) double? rating,
      @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
      int? ratingCount});

  @override
  $LocalizationModelCopyWith<$Res>? get name;
}

/// @nodoc
class __$$SpecialistModelImplCopyWithImpl<$Res>
    extends _$SpecialistModelCopyWithImpl<$Res, _$SpecialistModelImpl>
    implements _$$SpecialistModelImplCopyWith<$Res> {
  __$$SpecialistModelImplCopyWithImpl(
      _$SpecialistModelImpl _value, $Res Function(_$SpecialistModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? gender = freezed,
    Object? photo = freezed,
    Object? rating = freezed,
    Object? ratingCount = freezed,
  }) {
    return _then(_$SpecialistModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as LocalizationModel?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String?,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double?,
      ratingCount: freezed == ratingCount
          ? _value.ratingCount
          : ratingCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpecialistModelImpl implements _SpecialistModel {
  const _$SpecialistModelImpl(
      {@JsonKey(fromJson: parseFlexibleInt) this.id,
      this.name,
      this.gender,
      this.photo,
      @JsonKey(fromJson: parseFlexibleDouble) this.rating,
      @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
      this.ratingCount});

  factory _$SpecialistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpecialistModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  final int? id;
  @override
  final LocalizationModel? name;
  @override
  final String? gender;
  @override
  final String? photo;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? rating;
  @override
  @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
  final int? ratingCount;

  @override
  String toString() {
    return 'SpecialistModel(id: $id, name: $name, gender: $gender, photo: $photo, rating: $rating, ratingCount: $ratingCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpecialistModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.ratingCount, ratingCount) ||
                other.ratingCount == ratingCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, gender, photo, rating, ratingCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SpecialistModelImplCopyWith<_$SpecialistModelImpl> get copyWith =>
      __$$SpecialistModelImplCopyWithImpl<_$SpecialistModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpecialistModelImplToJson(
      this,
    );
  }
}

abstract class _SpecialistModel implements SpecialistModel {
  const factory _SpecialistModel(
      {@JsonKey(fromJson: parseFlexibleInt) final int? id,
      final LocalizationModel? name,
      final String? gender,
      final String? photo,
      @JsonKey(fromJson: parseFlexibleDouble) final double? rating,
      @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
      final int? ratingCount}) = _$SpecialistModelImpl;

  factory _SpecialistModel.fromJson(Map<String, dynamic> json) =
      _$SpecialistModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleInt)
  int? get id;
  @override
  LocalizationModel? get name;
  @override
  String? get gender;
  @override
  String? get photo;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get rating;
  @override
  @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
  int? get ratingCount;
  @override
  @JsonKey(ignore: true)
  _$$SpecialistModelImplCopyWith<_$SpecialistModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuickRequestPricingModel _$QuickRequestPricingModelFromJson(
    Map<String, dynamic> json) {
  return _QuickRequestPricingModel.fromJson(json);
}

/// @nodoc
mixin _$QuickRequestPricingModel {
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble)
  double? get vatRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
  double? get vatValue => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get total => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickRequestPricingModelCopyWith<QuickRequestPricingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickRequestPricingModelCopyWith<$Res> {
  factory $QuickRequestPricingModelCopyWith(QuickRequestPricingModel value,
          $Res Function(QuickRequestPricingModel) then) =
      _$QuickRequestPricingModelCopyWithImpl<$Res, QuickRequestPricingModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleDouble) double? price,
      @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble) double? vatRate,
      @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
      double? vatValue,
      @JsonKey(fromJson: parseFlexibleDouble) double? total,
      String? currency});
}

/// @nodoc
class _$QuickRequestPricingModelCopyWithImpl<$Res,
        $Val extends QuickRequestPricingModel>
    implements $QuickRequestPricingModelCopyWith<$Res> {
  _$QuickRequestPricingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = freezed,
    Object? vatRate = freezed,
    Object? vatValue = freezed,
    Object? total = freezed,
    Object? currency = freezed,
  }) {
    return _then(_value.copyWith(
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      vatRate: freezed == vatRate
          ? _value.vatRate
          : vatRate // ignore: cast_nullable_to_non_nullable
              as double?,
      vatValue: freezed == vatValue
          ? _value.vatValue
          : vatValue // ignore: cast_nullable_to_non_nullable
              as double?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickRequestPricingModelImplCopyWith<$Res>
    implements $QuickRequestPricingModelCopyWith<$Res> {
  factory _$$QuickRequestPricingModelImplCopyWith(
          _$QuickRequestPricingModelImpl value,
          $Res Function(_$QuickRequestPricingModelImpl) then) =
      __$$QuickRequestPricingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleDouble) double? price,
      @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble) double? vatRate,
      @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
      double? vatValue,
      @JsonKey(fromJson: parseFlexibleDouble) double? total,
      String? currency});
}

/// @nodoc
class __$$QuickRequestPricingModelImplCopyWithImpl<$Res>
    extends _$QuickRequestPricingModelCopyWithImpl<$Res,
        _$QuickRequestPricingModelImpl>
    implements _$$QuickRequestPricingModelImplCopyWith<$Res> {
  __$$QuickRequestPricingModelImplCopyWithImpl(
      _$QuickRequestPricingModelImpl _value,
      $Res Function(_$QuickRequestPricingModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = freezed,
    Object? vatRate = freezed,
    Object? vatValue = freezed,
    Object? total = freezed,
    Object? currency = freezed,
  }) {
    return _then(_$QuickRequestPricingModelImpl(
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      vatRate: freezed == vatRate
          ? _value.vatRate
          : vatRate // ignore: cast_nullable_to_non_nullable
              as double?,
      vatValue: freezed == vatValue
          ? _value.vatValue
          : vatValue // ignore: cast_nullable_to_non_nullable
              as double?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickRequestPricingModelImpl implements _QuickRequestPricingModel {
  const _$QuickRequestPricingModelImpl(
      {@JsonKey(fromJson: parseFlexibleDouble) this.price,
      @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble) this.vatRate,
      @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble) this.vatValue,
      @JsonKey(fromJson: parseFlexibleDouble) this.total,
      this.currency});

  factory _$QuickRequestPricingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickRequestPricingModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? price;
  @override
  @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble)
  final double? vatRate;
  @override
  @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
  final double? vatValue;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? total;
  @override
  final String? currency;

  @override
  String toString() {
    return 'QuickRequestPricingModel(price: $price, vatRate: $vatRate, vatValue: $vatValue, total: $total, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickRequestPricingModelImpl &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.vatRate, vatRate) || other.vatRate == vatRate) &&
            (identical(other.vatValue, vatValue) ||
                other.vatValue == vatValue) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, price, vatRate, vatValue, total, currency);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickRequestPricingModelImplCopyWith<_$QuickRequestPricingModelImpl>
      get copyWith => __$$QuickRequestPricingModelImplCopyWithImpl<
          _$QuickRequestPricingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickRequestPricingModelImplToJson(
      this,
    );
  }
}

abstract class _QuickRequestPricingModel implements QuickRequestPricingModel {
  const factory _QuickRequestPricingModel(
      {@JsonKey(fromJson: parseFlexibleDouble) final double? price,
      @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble)
      final double? vatRate,
      @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
      final double? vatValue,
      @JsonKey(fromJson: parseFlexibleDouble) final double? total,
      final String? currency}) = _$QuickRequestPricingModelImpl;

  factory _QuickRequestPricingModel.fromJson(Map<String, dynamic> json) =
      _$QuickRequestPricingModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get price;
  @override
  @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble)
  double? get vatRate;
  @override
  @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
  double? get vatValue;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get total;
  @override
  String? get currency;
  @override
  @JsonKey(ignore: true)
  _$$QuickRequestPricingModelImplCopyWith<_$QuickRequestPricingModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QuickCustomerModel _$QuickCustomerModelFromJson(Map<String, dynamic> json) {
  return _QuickCustomerModel.fromJson(json);
}

/// @nodoc
mixin _$QuickCustomerModel {
  String? get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickCustomerModelCopyWith<QuickCustomerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickCustomerModelCopyWith<$Res> {
  factory $QuickCustomerModelCopyWith(
          QuickCustomerModel value, $Res Function(QuickCustomerModel) then) =
      _$QuickCustomerModelCopyWithImpl<$Res, QuickCustomerModel>;
  @useResult
  $Res call({String? name});
}

/// @nodoc
class _$QuickCustomerModelCopyWithImpl<$Res, $Val extends QuickCustomerModel>
    implements $QuickCustomerModelCopyWith<$Res> {
  _$QuickCustomerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickCustomerModelImplCopyWith<$Res>
    implements $QuickCustomerModelCopyWith<$Res> {
  factory _$$QuickCustomerModelImplCopyWith(_$QuickCustomerModelImpl value,
          $Res Function(_$QuickCustomerModelImpl) then) =
      __$$QuickCustomerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name});
}

/// @nodoc
class __$$QuickCustomerModelImplCopyWithImpl<$Res>
    extends _$QuickCustomerModelCopyWithImpl<$Res, _$QuickCustomerModelImpl>
    implements _$$QuickCustomerModelImplCopyWith<$Res> {
  __$$QuickCustomerModelImplCopyWithImpl(_$QuickCustomerModelImpl _value,
      $Res Function(_$QuickCustomerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
  }) {
    return _then(_$QuickCustomerModelImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickCustomerModelImpl implements _QuickCustomerModel {
  const _$QuickCustomerModelImpl({this.name});

  factory _$QuickCustomerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickCustomerModelImplFromJson(json);

  @override
  final String? name;

  @override
  String toString() {
    return 'QuickCustomerModel(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickCustomerModelImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickCustomerModelImplCopyWith<_$QuickCustomerModelImpl> get copyWith =>
      __$$QuickCustomerModelImplCopyWithImpl<_$QuickCustomerModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickCustomerModelImplToJson(
      this,
    );
  }
}

abstract class _QuickCustomerModel implements QuickCustomerModel {
  const factory _QuickCustomerModel({final String? name}) =
      _$QuickCustomerModelImpl;

  factory _QuickCustomerModel.fromJson(Map<String, dynamic> json) =
      _$QuickCustomerModelImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(ignore: true)
  _$$QuickCustomerModelImplCopyWith<_$QuickCustomerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuickMapPointModel _$QuickMapPointModelFromJson(Map<String, dynamic> json) {
  return _QuickMapPointModel.fromJson(json);
}

/// @nodoc
mixin _$QuickMapPointModel {
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get lat => throw _privateConstructorUsedError;
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get lng => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuickMapPointModelCopyWith<QuickMapPointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickMapPointModelCopyWith<$Res> {
  factory $QuickMapPointModelCopyWith(
          QuickMapPointModel value, $Res Function(QuickMapPointModel) then) =
      _$QuickMapPointModelCopyWithImpl<$Res, QuickMapPointModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleDouble) double? lat,
      @JsonKey(fromJson: parseFlexibleDouble) double? lng});
}

/// @nodoc
class _$QuickMapPointModelCopyWithImpl<$Res, $Val extends QuickMapPointModel>
    implements $QuickMapPointModelCopyWith<$Res> {
  _$QuickMapPointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = freezed,
    Object? lng = freezed,
  }) {
    return _then(_value.copyWith(
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickMapPointModelImplCopyWith<$Res>
    implements $QuickMapPointModelCopyWith<$Res> {
  factory _$$QuickMapPointModelImplCopyWith(_$QuickMapPointModelImpl value,
          $Res Function(_$QuickMapPointModelImpl) then) =
      __$$QuickMapPointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: parseFlexibleDouble) double? lat,
      @JsonKey(fromJson: parseFlexibleDouble) double? lng});
}

/// @nodoc
class __$$QuickMapPointModelImplCopyWithImpl<$Res>
    extends _$QuickMapPointModelCopyWithImpl<$Res, _$QuickMapPointModelImpl>
    implements _$$QuickMapPointModelImplCopyWith<$Res> {
  __$$QuickMapPointModelImplCopyWithImpl(_$QuickMapPointModelImpl _value,
      $Res Function(_$QuickMapPointModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = freezed,
    Object? lng = freezed,
  }) {
    return _then(_$QuickMapPointModelImpl(
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickMapPointModelImpl implements _QuickMapPointModel {
  const _$QuickMapPointModelImpl(
      {@JsonKey(fromJson: parseFlexibleDouble) this.lat,
      @JsonKey(fromJson: parseFlexibleDouble) this.lng});

  factory _$QuickMapPointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickMapPointModelImplFromJson(json);

  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? lat;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  final double? lng;

  @override
  String toString() {
    return 'QuickMapPointModel(lat: $lat, lng: $lng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickMapPointModelImpl &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickMapPointModelImplCopyWith<_$QuickMapPointModelImpl> get copyWith =>
      __$$QuickMapPointModelImplCopyWithImpl<_$QuickMapPointModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickMapPointModelImplToJson(
      this,
    );
  }
}

abstract class _QuickMapPointModel implements QuickMapPointModel {
  const factory _QuickMapPointModel(
          {@JsonKey(fromJson: parseFlexibleDouble) final double? lat,
          @JsonKey(fromJson: parseFlexibleDouble) final double? lng}) =
      _$QuickMapPointModelImpl;

  factory _QuickMapPointModel.fromJson(Map<String, dynamic> json) =
      _$QuickMapPointModelImpl.fromJson;

  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get lat;
  @override
  @JsonKey(fromJson: parseFlexibleDouble)
  double? get lng;
  @override
  @JsonKey(ignore: true)
  _$$QuickMapPointModelImplCopyWith<_$QuickMapPointModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
