import 'package:easy_localization/easy_localization.dart';

import '../../generated/locale_keys.g.dart';

/// ترجمة رسائل الـ core/data بدون BuildContext (بعد تهيئة EasyLocalization).
abstract final class L10n {
  static String get noInternet => LocaleKeys.error_no_internet.tr();
  static String get tooManyRequests => LocaleKeys.error_too_many_requests.tr();
  static String get noInternetCheckNetwork => LocaleKeys.error_no_internet_check_network.tr();
  static String get forbiddenAccess => LocaleKeys.error_forbidden.tr();
  static String get accountNotAllowedForAction =>
      LocaleKeys.account_not_allowed_for_action.tr();
  static String get resourceNotFound => LocaleKeys.error_not_found.tr();
  static String get internalServerError => LocaleKeys.error_internal_server.tr();
  static String get connectionTimeout => LocaleKeys.error_timeout.tr();
  static String get unexpectedServerError => LocaleKeys.error_unexpected.tr();
  static String get requestCancelled => LocaleKeys.error_request_cancelled.tr();
  static String get unknownError => LocaleKeys.error_unexpected.tr();
  static String get loginError => LocaleKeys.error_sign_in_failed.tr();
  static String get invalidCredentials => LocaleKeys.error_invalid_credentials.tr();
  static String get userDataNotFound => LocaleKeys.user_data_not_found.tr();
  static String get centerSessionMissing => LocaleKeys.error_center_session_missing.tr();
  static String get cashierSessionMissing => LocaleKeys.error_cashier_session_missing.tr();
  static String get pageNotFound => LocaleKeys.page_not_found.tr();

}
