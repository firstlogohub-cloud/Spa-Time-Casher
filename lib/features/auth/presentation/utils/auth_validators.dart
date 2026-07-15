import 'package:easy_localization/easy_localization.dart';

import '../../../../generated/locale_keys.g.dart';

abstract final class AuthValidators {
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.validation_username_required.tr();
    }
    return null;
  }
  static String? comment(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.invalid_comment.tr();
    }
    return null;
  }
  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.validation_password_required.tr();
    }

    return null;
  }
  static String? cashierCode(String? value) {
    if (value == null || value.trim().length<4) {
      return LocaleKeys.cashier_code_required.tr();
    }

    return null;
  }
}
