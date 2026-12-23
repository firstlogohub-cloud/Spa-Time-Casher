import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

// Everything here is for display and text entry only. Values sent to the API
// and stored values never pass through these helpers.

/// Flutter's Arabic date data formats with Arabic-Indic digits once the
/// localization delegates have loaded. Called once before the app starts.
void useWesternDigits() => DateFormat.useNativeDigitsByDefaultFor('ar', false);

/// Arabic-Indic and Persian digits as 0-9. Other text is unchanged.
String toWesternDigits(String text) => text.replaceAllMapped(
  RegExp('[\u0660-\u0669\u06F0-\u06F9]'),
  (match) {
    final unit = match[0]!.codeUnitAt(0);
    return '${unit >= 0x06F0 ? unit - 0x06F0 : unit - 0x0660}';
  },
);

/// Keeps "+966..." in order inside Arabic text. For display only.
String ltrText(String text) => '\u2066$text\u2069';

/// An amount always shows two decimals. Text that is not a number is kept.
String formatAmount(Object? value) {
  if (value == null) return '—';
  if (value is num) return value.toStringAsFixed(2);
  final text = toWesternDigits(value.toString().trim());
  if (text.isEmpty) return '—';
  final number = num.tryParse(text);
  return number == null ? text : number.toStringAsFixed(2);
}

/// An amount in Saudi riyals: "250.00 SAR" and "250.00 ر.س".
String formatMoney(Object? value) {
  final amount = formatAmount(value);
  return amount == '—' ? amount : '$amount ${LocaleKeys.sar.tr()}';
}

/// The loaded language, also for code with no BuildContext.
String get _language => LocaleKeys.language_code.tr() == 'ar' ? 'ar' : 'en';

/// The translation of [baseKey] for [count], using Arabic grammar: one, two,
/// few (3-10), many (11-99) and other (100 and up, and zero). English only
/// differs between one and other, and fills the same keys.
String pluralText(String baseKey, int count) {
  final rest = count % 100;
  final form = switch (_language) {
    'ar' when count == 1 => 'one',
    'ar' when count == 2 => 'two',
    'ar' when rest >= 3 && rest <= 10 => 'few',
    'ar' when rest >= 11 => 'many',
    'ar' => 'other',
    _ => count == 1 ? 'one' : 'other',
  };
  return '${baseKey}_$form'.tr(args: ['$count']);
}

/// A number of minutes, from a number or numeric text.
String minutesText(Object? minutes) {
  final count = minutes is num
      ? minutes.toInt()
      : int.tryParse(toWesternDigits('${minutes ?? ''}').trim());
  return count == null ? '—' : pluralText('minutes_count', count);
}

/// The standard date: "2 Nov 2026" and "2 نوفمبر 2026". A value that also has
/// a time adds " · 02:05 PM". Unreadable text is shown as it came.
String displayDate(Object? value, {String fallback = '-'}) {
  if (value == null) return fallback;
  final text = value is DateTime ? '' : toWesternDigits('$value').trim();
  if (value is! DateTime && text.isEmpty) return fallback;
  final parsed = value is DateTime ? value : DateTime.tryParse(text);
  if (parsed == null) return text;
  final local = parsed.toLocal();
  try {
    final date = DateFormat('d MMM yyyy', _language).format(local);
    if (!text.contains(':')) return date;
    return '$date · ${DateFormat('hh:mm a', _language).format(local)}';
  } catch (_) {
    // Date symbols are only missing before the localization delegates load.
    return text.isEmpty ? '$value' : text;
  }
}

/// Arabic number keyboards can type ٠-٩; a digits-only filter would drop them.
/// Goes before such a filter in a numeric field.
class WesternDigitsInputFormatter extends TextInputFormatter {
  const WesternDigitsInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: toWesternDigits(newValue.text));
}
