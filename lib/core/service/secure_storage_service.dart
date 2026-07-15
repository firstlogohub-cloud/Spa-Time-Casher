import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SecureStorageService {
  final FlutterSecureStorage _storage;

  static const String _tokenKey = 'token';

  SecureStorageService(this._storage);

  /// Writes a value to secure storage safely by deleting it first to prevent duplicate item errors (-25299) on iOS/macOS.
  Future<void> _safeWrite(String key, String value) async {
    try {
      await _storage.delete(key: key);
    } catch (_) {}
    await _storage.write(key: key, value: value);
  }

  Future<void> writeToken(String value) async {
    await _safeWrite(_tokenKey, value);
  }

  Future<String?> readToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage =>  const FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
}