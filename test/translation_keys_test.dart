import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

final _dartIdentifier = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_]*$');

Map<String, dynamic> _load(String locale) => json.decode(
      File('assets/translations/$locale.json').readAsStringSync(),
    ) as Map<String, dynamic>;

void main() {
  final en = _load('en');
  final ar = _load('ar');

  test('every translation key is a valid Dart identifier', () {
    final invalid = {...en.keys, ...ar.keys}
        .where((key) => !_dartIdentifier.hasMatch(key))
        .toList();

    expect(invalid, isEmpty);
  });

  test('en and ar define the same keys', () {
    expect(en.keys.toSet().difference(ar.keys.toSet()), isEmpty);
    expect(ar.keys.toSet().difference(en.keys.toSet()), isEmpty);
  });

  // The app reads translations from CodegenLoader, not from the JSON files, so
  // a stale loader shows raw keys at runtime even when the JSON is complete.
  test('the generated loader matches the JSON files exactly', () {
    expect(CodegenLoader.mapLocales['en'], en);
    expect(CodegenLoader.mapLocales['ar'], ar);
  });

  test('the four keys that used to show raw resolve through the loader', () {
    for (final key in const [
      LocaleKeys.account_not_allowed_for_action,
      LocaleKeys.employee_no_assigned_shift,
      LocaleKeys.select_valid_time_slot,
      LocaleKeys.selected_time_unavailable,
    ]) {
      expect(CodegenLoader.mapLocales['en']![key], en[key]);
      expect(CodegenLoader.mapLocales['ar']![key], ar[key]);
      expect(en[key], isNotEmpty);
      expect(ar[key], isNotEmpty);
    }
  });

  test('payment method label keeps its wording', () {
    expect(LocaleKeys.payment_method, 'payment_method');
    expect(en[LocaleKeys.payment_method], 'Payment Method');
    expect(ar[LocaleKeys.payment_method], 'طريقة الدفع');
  });
}
