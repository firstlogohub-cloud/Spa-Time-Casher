import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../service/secure_storage_service.dart';
import '../service/hive_service.dart';

@lazySingleton
class AuthSessionNotifier extends ChangeNotifier {
  final SecureStorageService _secureStorage;
  final HiveService _hive;

  AuthSessionNotifier(this._secureStorage, this._hive);

  Future<bool> hasValidSession() async {
    final token = await _secureStorage.readToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> refreshSession() async {
    notifyListeners();
  }

  Future<void> onLoginSuccess() async {
    notifyListeners();
  }

  Future<void> clearAllLocalData() async {
    await _secureStorage.clearAll();
    await _hive.clearAll();
  }

  Future<void> signOut() async {
    await _secureStorage.clearAll();
    notifyListeners();
  }

  void notifySessionChanged() {
    notifyListeners();
  }
}
