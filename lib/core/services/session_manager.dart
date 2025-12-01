import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:bookia/core/services/app_logger.dart';

class SessionManager {
  static const _tokenKey = 'auth_token';
  static const _userKey = 'auth_user';

  // Single shared instance of secure storage
  static final FlutterSecureStorage _storage = const FlutterSecureStorage();
  // Fallback in-memory store for tests or environments where platform
  // secure storage isn't available.
  static final Map<String, String> _inMemoryFallback = {};

  static Future<void> saveToken(String token) async {
    try {
      await _storage.write(key: _tokenKey, value: token);
      appLogger.d('Saved auth token');
    } catch (e) {
      // In test environment flutter_secure_storage may be missing; fall back
      // to an in-memory store so tests can operate.
      _inMemoryFallback[_tokenKey] = token;
      appLogger.w('Secure storage write failed, using in-memory fallback');
    }
  }

  static Future<String?> getToken() async {
    try {
      final token = await _storage.read(key: _tokenKey);
      appLogger.d('Read auth token: ${token != null}');
      return token;
    } catch (e) {
      final token = _inMemoryFallback[_tokenKey];
      appLogger.w(
        'Secure storage read failed, using in-memory fallback: ${token != null}',
      );
      return token;
    }
  }

  static Future<void> deleteToken() async {
    try {
      await _storage.delete(key: _tokenKey);
      appLogger.d('Deleted auth token');
    } catch (e) {
      _inMemoryFallback.remove(_tokenKey);
      appLogger.w('Secure storage delete failed, removed from fallback');
    }
  }

  static Future<void> saveUser(String jsonString) async {
    try {
      await _storage.write(key: _userKey, value: jsonString);
    } catch (e) {
      _inMemoryFallback[_userKey] = jsonString;
    }
  }

  static Future<String?> getUser() async {
    try {
      return await _storage.read(key: _userKey);
    } catch (e) {
      return _inMemoryFallback[_userKey];
    }
  }

  static Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      appLogger.d('Cleared secure storage');
    } catch (e) {
      _inMemoryFallback.clear();
      appLogger.w('Secure storage clear failed, cleared fallback');
    }
  }
}
