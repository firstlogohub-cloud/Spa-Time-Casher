import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../service/secure_storage_service.dart';
import '../service/hive_service.dart';

@lazySingleton
class AuthSessionNotifier extends ChangeNotifier {
  final SecureStorageService _secureStorage;
  final HiveService _hive;

  AuthSessionNotifier(this._secureStorage, this._hive);

  final List<VoidCallback> _sessionChangeListeners = [];

  bool _sessionExpired = false;

  /// Push notifications: runs after a successful login.
  VoidCallback? onSignedIn;

  /// Push notifications: runs on log out before the session is cleared, so the
  /// device token can still be removed on the server with the cashier's JWT.
  Future<void> Function()? beforeSignOut;

  static const _beforeSignOutLimit = Duration(seconds: 12);

  /// The backend no longer accepts the stored token. The session is kept
  /// until the cashier logs in again or logs out.
  bool get sessionExpired => _sessionExpired;

  void markSessionExpired() {
    if (_sessionExpired) return;
    _sessionExpired = true;
    notifyListeners();
  }

  void addSessionChangeListener(VoidCallback listener) =>
      _sessionChangeListeners.add(listener);

  void removeSessionChangeListener(VoidCallback listener) =>
      _sessionChangeListeners.remove(listener);

  void _sessionChanged() {
    for (final listener in List<VoidCallback>.of(_sessionChangeListeners)) {
      try {
        listener();
      } catch (_) {
      }
    }
  }

  Future<bool> hasValidSession() async {
    final token = await _secureStorage.readToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> refreshSession() async {
    notifyListeners();
  }

  Future<void> onLoginSuccess() async {
    _sessionExpired = false;
    _sessionChanged();
    notifyListeners();
    try {
      onSignedIn?.call();
    } catch (_) {}
  }

  Future<void> clearAllLocalData() async {
    await _secureStorage.clearAll();
    await _hive.clearAll();
  }

  Future<void> signOut() async {
    final hook = beforeSignOut;
    if (hook != null) {
      try {
        await hook().timeout(_beforeSignOutLimit);
      } catch (_) {}
    }
    _sessionExpired = false;
    _sessionChanged();
    await _secureStorage.clearAll();
    await clearSessionIds();
    notifyListeners();
  }

  Future<void> clearSessionIds() async {
    try {
      await Future.wait([_hive.deleteCashierId(), _hive.deleteCenterId()]);
    } catch (_) {}
  }

  void notifySessionChanged() {
    notifyListeners();
  }
}
