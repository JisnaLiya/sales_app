import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static const _keyToken = 'token';
  static const _keyUserId = 'userId';
  static const _keyUsername = 'username';

  static Future<void> setToken(String value) async =>
      await _storage.write(key: _keyToken, value: value);

  static Future<void> setUserId(String value) async =>
      await _storage.write(key: _keyUserId, value: value);

  static Future<void> setUsername(String value) async =>
      await _storage.write(key: _keyUsername, value: value);

  static Future<String?> get token async => await _storage.read(key: _keyToken);
  static Future<String?> get userId async => await _storage.read(key: _keyUserId);
  static Future<String?> get username async => await _storage.read(key: _keyUsername);

  static Future<void> clear() async => await _storage.deleteAll();
}
