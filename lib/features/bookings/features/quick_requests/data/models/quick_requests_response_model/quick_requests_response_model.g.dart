// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_requests_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickRequestsResponseModelImpl _$$QuickRequestsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestsResponseModelImpl(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : QuickRequestsDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuickRequestsResponseModelImplToJson(
        _$QuickRequestsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$QuickRequestsDataModelImpl _$$QuickRequestsDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestsDataModelImpl(
      requests: parseQuickRequestRows(json['requests']),
    );

Map<String, dynamic> _$$QuickRequestsDataModelImplToJson(
        _$QuickRequestsDataModelImpl instance) =>
    <String, dynamic>{
      'requests': instance.requests,
    };

_$QuickRequestModelImpl _$$QuickRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestModelImpl(
      id: parseFlexibleInt(json['id']),
      status: json['status'] as String?,
      serviceAt: json['service_at'] as String?,
      duration: parseFlexibleInt(json['duration']),
      category: json['category'] == null
          ? null
          : QuickRequestCategoryModel.fromJson(
              json['category'] as Map<String, dynamic>),
      windowStart: json['window_start'] == null
          ? null
          : QuickRequestTimeModel.fromJson(
              json['window_start'] as Map<String, dynamic>),
      windowEnd: json['window_end'] == null
          ? null
          : QuickRequestTimeModel.fromJson(
              json['window_end'] as Map<String, dynamic>),
      expiresAt: json['expires_at'] == null
          ? null
          : QuickRequestTimeModel.fromJson(
              json['expires_at'] as Map<String, dynamic>),
      secondsLeft: parseFlexibleInt(json['seconds_left']),
      offersCount: parseFlexibleInt(json['offers_count']),
      neighborhood: json['neighborhood'] as String?,
      distanceKm: parseFlexibleDouble(json['distance_km']),
      myOffer: json['my_offer'] == null
          ? null
          : QuickRequestOfferModel.fromJson(
              json['my_offer'] as Map<String, dynamic>),
      canPrice: json['can_price'] as bool?,
      customer: json['customer'] == null
          ? null
          : QuickCustomerModel.fromJson(
              json['customer'] as Map<String, dynamic>),
      map: json['map'] == null
          ? null
          : QuickMapPointModel.fromJson(json['map'] as Map<String, dynamic>),
      rivalsCount: parseFlexibleInt(json['rivals_count']),
      selectedOffer: json['selected_offer'] == null
          ? null
          : QuickRequestOfferModel.fromJson(
              json['selected_offer'] as Map<String, dynamic>),
      pricing: json['pricing'] == null
          ? null
          : QuickRequestPricingModel.fromJson(
              json['pricing'] as Map<String, dynamic>),
      orderId: parseFlexibleInt(json['order_id']),
    );

Map<String, dynamic> _$$QuickRequestModelImplToJson(
        _$QuickRequestModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'service_at': instance.serviceAt,
      'duration': instance.duration,
      'category': instance.category,
      'window_start': instance.windowStart,
      'window_end': instance.windowEnd,
      'expires_at': instance.expiresAt,
      'seconds_left': instance.secondsLeft,
      'offers_count': instance.offersCount,
      'neighborhood': instance.neighborhood,
      'distance_km': instance.distanceKm,
      'my_offer': instance.myOffer,
      'can_price': instance.canPrice,
      'customer': instance.customer,
      'map': instance.map,
      'rivals_count': instance.rivalsCount,
      'selected_offer': instance.selectedOffer,
      'pricing': instance.pricing,
      'order_id': instance.orderId,
    };

_$QuickRequestCategoryModelImpl _$$QuickRequestCategoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestCategoryModelImpl(
      id: parseFlexibleInt(json['id']),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuickRequestCategoryModelImplToJson(
        _$QuickRequestCategoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$QuickRequestTimeModelImpl _$$QuickRequestTimeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestTimeModelImpl(
      date: json['date'] as String?,
      time: json['time'] as String?,
      iso: json['iso'] as String?,
      datetime: json['datetime'] as String?,
    );

Map<String, dynamic> _$$QuickRequestTimeModelImplToJson(
        _$QuickRequestTimeModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'time': instance.time,
      'iso': instance.iso,
      'datetime': instance.datetime,
    };

_$QuickRequestOfferModelImpl _$$QuickRequestOfferModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestOfferModelImpl(
      id: parseFlexibleInt(json['id']),
      price: parseFlexibleDouble(json['price']),
      commissionRate: parseFlexibleDouble(json['commission_rate']),
      commission: parseFlexibleDouble(json['commission']),
      net: parseFlexibleDouble(json['net']),
      specialist: json['specialist'] == null
          ? null
          : SpecialistModel.fromJson(
              json['specialist'] as Map<String, dynamic>),
      startsAt: json['starts_at'] == null
          ? null
          : QuickRequestTimeModel.fromJson(
              json['starts_at'] as Map<String, dynamic>),
      endsAt: json['ends_at'] == null
          ? null
          : QuickRequestTimeModel.fromJson(
              json['ends_at'] as Map<String, dynamic>),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$QuickRequestOfferModelImplToJson(
        _$QuickRequestOfferModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'price': instance.price,
      'commission_rate': instance.commissionRate,
      'commission': instance.commission,
      'net': instance.net,
      'specialist': instance.specialist,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'status': instance.status,
    };

_$SpecialistModelImpl _$$SpecialistModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SpecialistModelImpl(
      id: parseFlexibleInt(json['id']),
      name: json['name'] == null
          ? null
          : LocalizationModel.fromJson(json['name'] as Map<String, dynamic>),
      gender: json['gender'] as String?,
      photo: json['photo'] as String?,
      rating: parseFlexibleDouble(json['rating']),
      ratingCount: parseFlexibleInt(json['rating_count']),
    );

Map<String, dynamic> _$$SpecialistModelImplToJson(
        _$SpecialistModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'gender': instance.gender,
      'photo': instance.photo,
      'rating': instance.rating,
      'rating_count': instance.ratingCount,
    };

_$QuickRequestPricingModelImpl _$$QuickRequestPricingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickRequestPricingModelImpl(
      price: parseFlexibleDouble(json['price']),
      vatRate: parseFlexibleDouble(json['vat_rate']),
      vatValue: parseFlexibleDouble(json['vat_value']),
      total: parseFlexibleDouble(json['total']),
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$$QuickRequestPricingModelImplToJson(
        _$QuickRequestPricingModelImpl instance) =>
    <String, dynamic>{
      'price': instance.price,
      'vat_rate': instance.vatRate,
      'vat_value': instance.vatValue,
      'total': instance.total,
      'currency': instance.currency,
    };

_$QuickCustomerModelImpl _$$QuickCustomerModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickCustomerModelImpl(
      name: json['name'] as String?,
    );

Map<String, dynamic> _$$QuickCustomerModelImplToJson(
        _$QuickCustomerModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

_$QuickMapPointModelImpl _$$QuickMapPointModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickMapPointModelImpl(
      lat: parseFlexibleDouble(json['lat']),
      lng: parseFlexibleDouble(json['lng']),
    );

Map<String, dynamic> _$$QuickMapPointModelImplToJson(
        _$QuickMapPointModelImpl instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };
