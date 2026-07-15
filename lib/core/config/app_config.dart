import 'environment.dart';

class AppConfig {
  static String get baseUrl => Environment.baseUrl;
  static const String appName = 'SpaTime Cashier';
  static const String encryptedBoxName = 'spatime_secure_box';
  static const String cachedSpecialistsBox = 'cached_specialists';
  static const String cachedWorkingHoursBox = 'cached_working_hours';
}
