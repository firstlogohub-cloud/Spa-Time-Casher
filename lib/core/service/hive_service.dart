import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../config/app_config.dart';

/// خدمة Hive مركزية — جاهزة للـ caching لما تضيف features جديدة.
@lazySingleton
class HiveService {
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;

    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox<dynamic>(AppConfig.cachedSpecialistsBox),
      Hive.openBox<dynamic>(AppConfig.cachedWorkingHoursBox),
      Hive.openBox<dynamic>(AppConfig.encryptedBoxName),
    ]);

    _isInitialized = true;
  }

  Box<dynamic> box(String name) {
    _ensureInitialized();
    return Hive.box<dynamic>(name);
  }

  Future<void> put(String boxName, String key, dynamic value) async {
    await box(boxName).put(key, value);
  }

  T? get<T>(String boxName, String key, {T? defaultValue}) {
    final value = box(boxName).get(key, defaultValue: defaultValue);
    return value is T ? value : defaultValue;
  }

  Future<void> delete(String boxName, String key) async {
    await box(boxName).delete(key);
  }

  Future<void> clearBox(String boxName) async {
    await box(boxName).clear();
  }

  Future<void> clearAll() async {
    _ensureInitialized();
    await Future.wait([
      clearBox(AppConfig.cachedSpecialistsBox),
      clearBox(AppConfig.cachedWorkingHoursBox),
      clearBox(AppConfig.encryptedBoxName),
    ]);
  }

  bool containsKey(String boxName, String key) {
    return box(boxName).containsKey(key);
  }

  void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError('HiveService.init() must be called before using Hive boxes.');
    }
  }

  // ==========================================
  // Helper methods for App Settings & Metadata
  // ==========================================

  // Center ID
  Future<void> writeCenterId(String value) async {
    await put(AppConfig.encryptedBoxName, 'centerId', value);
  }

  String? readCenterId() {
    return get<String>(AppConfig.encryptedBoxName, 'centerId');
  }

  int? readCenterIdAsInt() {
    final stored = readCenterId();
    if (stored == null || stored.trim().isEmpty) return null;
    return int.tryParse(stored.trim());
  }

  Future<void> deleteCenterId() async {
    await delete(AppConfig.encryptedBoxName, 'centerId');
  }

  // Center Status
  Future<void> writeCenterStatus(String value) async {
    await put(AppConfig.encryptedBoxName, 'centerStatus', value);
  }

  String? readCenterStatus() {
    return get<String>(AppConfig.encryptedBoxName, 'centerStatus');
  }

  Future<void> deleteCenterStatus() async {
    await delete(AppConfig.encryptedBoxName, 'centerStatus');
  }

  // Cashier ID
  Future<void> writeCashierId(String value) async {
    await put(AppConfig.encryptedBoxName, 'cashierId', value);
  }

  String? readCashierId() {
    return get<String>(AppConfig.encryptedBoxName, 'cashierId');
  }

  int? readCashierIdAsInt() {
    final stored = readCashierId();
    if (stored == null || stored.trim().isEmpty) return null;
    return int.tryParse(stored.trim());
  }

  Future<void> deleteCashierId() async {
    await delete(AppConfig.encryptedBoxName, 'cashierId');
  }

  // Language Code
  Future<void> writeLanguageCode(String value) async {
    await put(AppConfig.encryptedBoxName, 'languageCode', value);
  }

  String? readLanguageCode() {
    return get<String>(AppConfig.encryptedBoxName, 'languageCode');
  }
}
