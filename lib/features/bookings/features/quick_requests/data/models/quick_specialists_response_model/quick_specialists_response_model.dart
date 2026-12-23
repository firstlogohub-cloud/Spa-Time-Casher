import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/models/localization_model.dart';
import '../../../../../../../core/utils/json_num.dart';

part 'quick_specialists_response_model.freezed.dart';
part 'quick_specialists_response_model.g.dart';

@freezed
class QuickSpecialistsResponseModel with _$QuickSpecialistsResponseModel {
  const factory QuickSpecialistsResponseModel({
    String? message,
    QuickSpecialistsDataModel? data,
  }) = _QuickSpecialistsResponseModel;

  factory QuickSpecialistsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickSpecialistsResponseModelFromJson(json);
}

@freezed
class QuickSpecialistsDataModel with _$QuickSpecialistsDataModel {
  const factory QuickSpecialistsDataModel({
    List<QuickSpecialistModel?>? specialists,
  }) = _QuickSpecialistsDataModel;

  factory QuickSpecialistsDataModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickSpecialistsDataModelFromJson(json);
}

@freezed
class QuickSpecialistModel with _$QuickSpecialistModel {
  const factory QuickSpecialistModel({
    @JsonKey(fromJson: parseFlexibleInt) int? id,
    LocalizationModel? name,
    String? photo,

    String? availability,

    @JsonKey(name: 'available_from')
    String? availableFrom,

    List<String>? slots,
  }) = _QuickSpecialistModel;

  factory QuickSpecialistModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$QuickSpecialistModelFromJson(json);
}

QuickSpecialistsDataModel parseQuickSpecialistsData(Map<String, dynamic> json) {
  final rows = json['specialists'];
  if (rows is! List) return const QuickSpecialistsDataModel(specialists: []);
  final specialists = <QuickSpecialistModel?>[];
  for (final row in rows) {
    final parsed = tryParseQuickSpecialist(row);
    if (parsed != null) specialists.add(parsed);
  }
  return QuickSpecialistsDataModel(specialists: specialists);
}

QuickSpecialistModel? tryParseQuickSpecialist(Object? row) {
  if (row is! Map) return null;
  final id = parseFlexibleInt(row['id']);
  if (id == null || id <= 0) return null;

  final rawSlots = row['slots'];
  final slots = <String>[];
  if (rawSlots is List) {
    for (final slot in rawSlots) {
      if (slot is String && slot.trim().isNotEmpty && !slots.contains(slot.trim())) {
        slots.add(slot.trim());
      }
    }
  }

  String? asText(Object? value) =>
      value is String && value.trim().isNotEmpty ? value.trim() : null;

  return QuickSpecialistModel(
    id: id,
    name: _parseName(row['name']),
    photo: asText(row['photo']),
    availability: asText(row['availability']),
    availableFrom: asText(row['available_from']),
    slots: slots,
  );
}

LocalizationModel? _parseName(Object? value) {
  if (value is String && value.trim().isNotEmpty) {
    return LocalizationModel(ar: value.trim(), en: value.trim());
  }
  if (value is Map) {
    String? pick(Object? v) => v is String && v.trim().isNotEmpty ? v.trim() : null;
    final ar = pick(value['ar']);
    final en = pick(value['en']);
    if (ar == null && en == null) return null;
    return LocalizationModel(ar: ar, en: en);
  }
  return null;
}
