import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../auth/token_expiry.dart';
import '../../constants/api_endpoints.dart';
import '../../network/api_client.dart';
import 'cashier_push_target.dart';

/// A cashier session the backend should still accept.
class CashierPushSession {
  const CashierPushSession(this.cashierId);

  final String cashierId;

  /// Null when there is no usable session: no stored JWT, the backend already
  /// rejected it, or it has expired (the backend has no refresh route).
  static CashierPushSession? resolve({
    required bool sessionExpired,
    required String? jwt,
    required String? cashierId,
    required DateTime now,
  }) {
    if (sessionExpired) return null;
    if (jwt == null || jwt.trim().isEmpty) return null;
    final expiry = tokenExpiry(jwt);
    if (expiry != null && !expiry.isAfter(now.toUtc())) return null;
    return CashierPushSession(cashierId?.trim() ?? '');
  }
}

/// Remembers which cashier + FCM token the backend last accepted and when, so
/// the same registration is not sent again on every app start.
abstract class PushRegistrationStore {
  Future<String?> read();
  Future<void> write(String value);
  Future<void> delete();
}

class SecurePushRegistrationStore implements PushRegistrationStore {
  SecurePushRegistrationStore(this._storage);

  final FlutterSecureStorage _storage;

  static const _key = 'cashier_push_registration';

  @override
  Future<String?> read() async {
    try {
      return await _storage.read(key: _key);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(String value) async {
    try {
      await _storage.write(key: _key, value: value);
    } catch (_) {}
  }

  @override
  Future<void> delete() async {
    try {
      await _storage.delete(key: _key);
    } catch (_) {}
  }
}

/// Links this device's FCM token to the signed-in cashier
/// (`employees.token` / `employees.device_type`) and unlinks it on log out.
///
/// Backend: `POST /end-user/set_cashier_token {token, device_type}` and
/// `POST /end-user/remove_cashier_token`, both with the cashier JWT; success
/// is code 636.
class CashierPushTokenRegistrar {
  CashierPushTokenRegistrar({
    required ApiClient apiClient,
    required PushRegistrationStore store,
    required Future<CashierPushSession?> Function() currentSession,
    required this.deviceType,
    this.removeTimeout = const Duration(seconds: 5),
    void Function(String message)? log,
    DateTime Function()? clock,
  })  : _api = apiClient,
        _store = store,
        _currentSession = currentSession,
        _log = log ?? _debugLog,
        _now = clock ?? DateTime.now;

  final ApiClient _api;
  final PushRegistrationStore _store;
  final Future<CashierPushSession?> Function() _currentSession;
  final void Function(String message) _log;
  final DateTime Function() _now;

  /// How long an accepted registration is trusted. The backend keeps one
  /// token per cashier and can replace or clear it (another device of the
  /// same cashier, a cleanup) without telling this device, so an app start
  /// after this long confirms the token again with one `set_cashier_token`.
  static const registrationMaxAge = Duration(hours: 24);

  /// `ios` or `android`. On `android` the backend sends new bookings as
  /// data-only messages.
  final String deviceType;
  final Duration removeTimeout;

  /// Bumped on every unregister, so a registration that was in flight during
  /// log out does not record itself afterwards.
  int _generation = 0;
  final Map<String, Future<bool>> _inFlight = {};

  static void _debugLog(String message) {
    if (kDebugMode) debugPrint('[CashierPush] $message');
  }

  /// `cashierId|token|acceptedAtMillis`.
  String _marker(String cashierId, String token) =>
      '$cashierId|$token|${_now().millisecondsSinceEpoch}';

  /// True when [stored] says the backend accepted [token] for [cashierId]
  /// less than [registrationMaxAge] ago. Another cashier or token, a record
  /// without a time (written before it had one), a time in the future (clock
  /// changed) or an unreadable one all count as not registered.
  @visibleForTesting
  bool isFreshRegistration(String? stored, String cashierId, String token) {
    final prefix = '$cashierId|$token|';
    if (stored == null || !stored.startsWith(prefix)) return false;
    final at = int.tryParse(stored.substring(prefix.length));
    if (at == null) return false;
    final age = _now().difference(DateTime.fromMillisecondsSinceEpoch(at));
    return !age.isNegative && age < registrationMaxAge;
  }

  /// Sends [token] unless the backend accepted it for this cashier within
  /// [registrationMaxAge]: a changed token, another cashier or a stale record
  /// is sent again; an unchanged recent one costs no request.
  /// [force] sends it anyway (after a login: another device of the same
  /// cashier may have taken the account's single token slot).
  /// Returns true when the backend has the token.
  Future<bool> register(String? token, {bool force = false}) {
    final value = token?.trim() ?? '';
    if (value.isEmpty) return Future.value(false);
    final key = '$force|$value';
    // The block body matters: `=> _inFlight.remove(key)` would hand
    // whenComplete this same future to wait for, and it would never finish.
    return _inFlight[key] ??= _register(value, force).whenComplete(() {
      _inFlight.remove(key);
    });
  }

  Future<bool> _register(String token, bool force) async {
    final generation = _generation;
    final session = await _currentSession();
    if (session == null) {
      _log('register skipped: no valid session');
      return false;
    }
    if (!force &&
        isFreshRegistration(await _store.read(), session.cashierId, token)) {
      _log('register skipped: already registered ${maskPushToken(token)}');
      return true;
    }
    try {
      final response = await _api.request<dynamic>(
        url: ApiEndpoints.setCashierToken,
        method: 'POST',
        data: {'token': token, 'device_type': deviceType},
      );
      if (!response.success) {
        _log('register rejected (code ${response.code})');
        return false;
      }
      if (generation != _generation) return false;
      await _store.write(_marker(session.cashierId, token));
      _log('registered ${maskPushToken(token)} as $deviceType');
      return true;
    } catch (e) {
      _log('register failed: ${e.runtimeType}');
      return false;
    }
  }

  /// Removes the token from the backend while the session still works, and
  /// forgets the local record. Never throws; log out goes ahead regardless.
  /// Returns true only when the backend confirmed the removal.
  Future<bool> unregister() async {
    _generation++;
    final session = await _currentSession();
    await _store.delete();
    if (session == null) {
      _log('unregister: no valid session, server token left as is');
      return false;
    }
    try {
      final response = await _api
          .request<dynamic>(
            url: ApiEndpoints.removeCashierToken,
            method: 'POST',
            data: const <String, dynamic>{},
          )
          .timeout(removeTimeout);
      if (!response.success) {
        _log('unregister rejected (code ${response.code})');
        return false;
      }
      _log('unregistered');
      return true;
    } catch (e) {
      _log('unregister failed: ${e.runtimeType}');
      return false;
    }
  }
}
