import 'package:easy_localization/easy_localization.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
class Validators {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.field_required.tr();
    }
    return null;
  }
}