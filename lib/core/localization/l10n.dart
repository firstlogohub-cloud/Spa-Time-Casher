import 'package:easy_localization/easy_localization.dart';

import '../../generated/locale_keys.g.dart';

/// ترجمة رسائل الـ core/data بدون BuildContext (بعد تهيئة EasyLocalization).
abstract final class L10n {
  static String get sessionExpired => LocaleKeys.session_expired.tr();
  static String get noInternet => LocaleKeys.no_internet.tr();
  static String get noInternetCheckNetwork => LocaleKeys.no_internet_check_network.tr();
  static String get forbiddenAccess => LocaleKeys.forbidden_access.tr();
  static String get resourceNotFound => LocaleKeys.resource_not_found.tr();
  static String get internalServerError => LocaleKeys.internal_server_error.tr();
  static String get connectionTimeout => LocaleKeys.connection_timeout.tr();
  static String get unexpectedServerError => LocaleKeys.unexpected_server_error.tr();
  static String get requestCancelled => LocaleKeys.request_cancelled.tr();
  static String get unknownError => LocaleKeys.unknown_error.tr();
  static String get loginError => LocaleKeys.login_error.tr();
  static String get userDataNotFound => LocaleKeys.user_data_not_found.tr();
  static String get pageNotFound => LocaleKeys.page_not_found.tr();

  static String pageNotFoundWithPath(String path) =>
      LocaleKeys.page_not_found_with_path.tr(namedArgs: {'path': path});
}
