import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/models/localization_model.dart';
import '../../../../../../../core/utils/helper/app_log.dart';
import '../../../../../../../core/utils/json_num.dart';

part 'quick_requests_response_model.freezed.dart';
part 'quick_requests_response_model.g.dart';

@freezed
class QuickRequestsResponseModel
    with _$QuickRequestsResponseModel {
  const factory QuickRequestsResponseModel({
    // required bool status,
    // required String code,
     String ?message,
     QuickRequestsDataModel? data,
  }) = _QuickRequestsResponseModel;

  factory QuickRequestsResponseModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestsResponseModelFromJson(json);
}

@freezed
class QuickRequestsDataModel with _$QuickRequestsDataModel {
  const factory QuickRequestsDataModel({
    @JsonKey(fromJson: parseQuickRequestRows) List<QuickRequestModel?>? requests,
  }) = _QuickRequestsDataModel;

  factory QuickRequestsDataModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestsDataModelFromJson(json);
}

@freezed
class QuickRequestModel with _$QuickRequestModel {
  const factory QuickRequestModel({
    @JsonKey(fromJson: parseFlexibleInt) int? id,
     String ?status,

    @JsonKey(name: 'service_at')
     String ?serviceAt,

    @JsonKey(fromJson: parseFlexibleInt) int? duration,

    QuickRequestCategoryModel? category,

    @JsonKey(name: 'window_start')
     QuickRequestTimeModel? windowStart,

    @JsonKey(name: 'window_end')
     QuickRequestTimeModel? windowEnd,

    @JsonKey(name: 'expires_at')
     QuickRequestTimeModel ?expiresAt,

    @JsonKey(name: 'seconds_left', fromJson: parseFlexibleInt)
     int ?secondsLeft,

    @JsonKey(name: 'offers_count', fromJson: parseFlexibleInt)
     int? offersCount,

     String? neighborhood,

    @JsonKey(name: 'distance_km', fromJson: parseFlexibleDouble)
     double? distanceKm,

    @JsonKey(name: 'my_offer')
    QuickRequestOfferModel? myOffer,

    @JsonKey(name: 'can_price')
     bool? canPrice,

    QuickCustomerModel? customer,
    QuickMapPointModel? map,
    @JsonKey(name: 'rivals_count', fromJson: parseFlexibleInt)
    int? rivalsCount,

    @JsonKey(name: 'selected_offer')
    QuickRequestOfferModel? selectedOffer,
    QuickRequestPricingModel? pricing,
    @JsonKey(name: 'order_id', fromJson: parseFlexibleInt)
    int? orderId,
  }) = _QuickRequestModel;

  factory QuickRequestModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestModelFromJson(json);
}

@freezed
class QuickRequestCategoryModel with _$QuickRequestCategoryModel {
  const factory QuickRequestCategoryModel({
    @JsonKey(fromJson: parseFlexibleInt) int? id,
    LocalizationModel? name,
  }) = _QuickRequestCategoryModel;

  factory QuickRequestCategoryModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestCategoryModelFromJson(json);
}

@freezed
class QuickRequestTimeModel with _$QuickRequestTimeModel {
  const factory QuickRequestTimeModel({
     String ?date,
     String ?time,
     String ?iso,
     String? datetime,
  }) = _QuickRequestTimeModel;

  factory QuickRequestTimeModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestTimeModelFromJson(json);
}

@freezed
class QuickRequestOfferModel with _$QuickRequestOfferModel {
  const factory QuickRequestOfferModel({
    @JsonKey(fromJson: parseFlexibleInt) int? id,
    @JsonKey(fromJson: parseFlexibleDouble) double? price,

    @JsonKey(name: 'commission_rate', fromJson: parseFlexibleDouble)
     double ?commissionRate,

    @JsonKey(fromJson: parseFlexibleDouble) double? commission,
    @JsonKey(fromJson: parseFlexibleDouble) double? net,
     SpecialistModel? specialist,

    @JsonKey(name: 'starts_at')
     QuickRequestTimeModel ?startsAt,

    @JsonKey(name: 'ends_at')
     QuickRequestTimeModel ?endsAt,

     String? status,
  }) = _QuickRequestOfferModel;

  factory QuickRequestOfferModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestOfferModelFromJson(json);
}

@freezed
class SpecialistModel with _$SpecialistModel {
  const factory SpecialistModel({
    @JsonKey(fromJson: parseFlexibleInt) int ?id,
    LocalizationModel? name,
     String? gender,
     String? photo,
    @JsonKey(fromJson: parseFlexibleDouble) double? rating,

    @JsonKey(name: 'rating_count', fromJson: parseFlexibleInt)
     int? ratingCount,
  }) = _SpecialistModel;

  factory SpecialistModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$SpecialistModelFromJson(json);
}

@freezed
class QuickRequestPricingModel with _$QuickRequestPricingModel {
  const factory QuickRequestPricingModel({
    @JsonKey(fromJson: parseFlexibleDouble) double? price,
    @JsonKey(name: 'vat_rate', fromJson: parseFlexibleDouble)
    double? vatRate,
    @JsonKey(name: 'vat_value', fromJson: parseFlexibleDouble)
    double? vatValue,
    @JsonKey(fromJson: parseFlexibleDouble) double? total,
    String? currency,
  }) = _QuickRequestPricingModel;

  factory QuickRequestPricingModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickRequestPricingModelFromJson(json);
}

@freezed
class QuickCustomerModel with _$QuickCustomerModel {
  const factory QuickCustomerModel({
    String? name,
  }) = _QuickCustomerModel;

  factory QuickCustomerModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickCustomerModelFromJson(json);
}

@freezed
class QuickMapPointModel with _$QuickMapPointModel {
  const factory QuickMapPointModel({
    @JsonKey(fromJson: parseFlexibleDouble) double? lat,
    @JsonKey(fromJson: parseFlexibleDouble) double? lng,
  }) = _QuickMapPointModel;

  factory QuickMapPointModel.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$QuickMapPointModelFromJson(json);
}

List<QuickRequestModel?>? parseQuickRequestRows(Object? json) {
  if (json is! List) return null;
  final rows = <QuickRequestModel?>[];
  for (final row in json) {
    final parsed = tryParseQuickRequest(row);
    if (parsed != null) {
      rows.add(parsed);
    } else {
      final id = row is Map ? row['id'] : null;
      AppLog.d('Quick request row ${id ?? '(no id)'} dropped: unreadable');
    }
  }
  return rows;
}

QuickRequestModel? tryParseQuickRequest(Object? json) {
  if (json is! Map) return null;
  try {
    return parseQuickRequest(json);
  } catch (_) {
    return null;
  }
}

QuickRequestModel parseQuickRequest(Map json) =>
    QuickRequestModel.fromJson(normalizeQuickRequestJson(json));

const _timeKeys = ['window_start', 'window_end', 'expires_at'];
const _offerTimeKeys = ['starts_at', 'ends_at'];

Map<String, dynamic> normalizeQuickRequestJson(Map json) {
  final out = Map<String, dynamic>.from(json);
  if (out.containsKey('can_price')) out['can_price'] = _flexibleBool(out['can_price']);
  for (final key in _timeKeys) {
    if (out.containsKey(key)) out[key] = _timeJson(out[key]);
  }
  if (out.containsKey('category')) {
    final category = out['category'];
    out['category'] = category is Map ? _withLocalizedName(category) : null;
  }
  for (final key in const ['my_offer', 'selected_offer']) {
    if (out.containsKey(key)) out[key] = _offerJson(out[key]);
  }
  for (final key in const ['map', 'pricing']) {
    if (out.containsKey(key) && out[key] is! Map) out[key] = null;
  }
  if (out.containsKey('customer')) {
    final customer = out['customer'];
    out['customer'] = customer is String
        ? {'name': customer}
        : customer is Map
            ? (Map<String, dynamic>.from(customer)
              ..update('name', (v) => v is String ? v : null, ifAbsent: () => null))
            : null;
  }
  if (out['status'] != null && out['status'] is! String) out['status'] = '${out['status']}';
  for (final key in const ['service_at', 'neighborhood']) {
    if (out[key] != null && out[key] is! String) out[key] = null;
  }
  return out;
}

Map<String, dynamic>? _offerJson(Object? offer) {
  if (offer is! Map) return null;
  final out = Map<String, dynamic>.from(offer);
  for (final key in _offerTimeKeys) {
    if (out.containsKey(key)) out[key] = _timeJson(out[key]);
  }
  final specialist = out['specialist'];
  out['specialist'] = specialist is Map ? _withLocalizedName(specialist) : null;
  if (out['status'] != null && out['status'] is! String) out['status'] = '${out['status']}';
  return out;
}

final _dateTimeString = RegExp(r'^\d{4}-\d{2}-\d{2}[ T]\d{2}:\d{2}');

Map<String, dynamic>? _timeJson(Object? value) {
  if (value is String) {
    final text = value.trim();
    if (text.isEmpty) return null;
    if (!_dateTimeString.hasMatch(text)) {
      throw FormatException('Not a date-time', value);
    }
    return {'datetime': text};
  }
  if (value is! Map) return null;
  return Map<String, dynamic>.from(value)
    ..updateAll((_, v) => v == null || v is String ? v : '$v');
}

Map<String, dynamic> _withLocalizedName(Map json) {
  final out = Map<String, dynamic>.from(json);
  final name = out['name'];
  if (name is String) {
    out['name'] = {'ar': name, 'en': name};
  } else if (name is Map) {
    out['name'] = {
      'ar': name['ar'] is String ? name['ar'] : null,
      'en': name['en'] is String ? name['en'] : null,
    };
  } else {
    out['name'] = null;
  }
  return out;
}

bool? _flexibleBool(Object? value) {
  if (value is bool) return value;
  if (value is num) return value == 1 ? true : (value == 0 ? false : null);
  if (value is String) {
    switch (value.trim().toLowerCase()) {
      case 'true':
      case '1':
        return true;
      case 'false':
      case '0':
        return false;
    }
  }
  return null;
}
