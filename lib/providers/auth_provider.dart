import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/services/api_client.dart';
import '../core/constants/api_endpoints.dart';
import '../core/services/secure_storage.dart';

class AuthProvider extends ChangeNotifier {
  final ApiClient _api = ApiClient();

  String? _token;
  String? _userId;
  String? _username;

  String? get token => _token;
  String? get userId => _userId;
  String? get username => _username;
  bool get isLoggedIn => _token != null && _token!.isNotEmpty;

  Future<bool> login(
      {required String username, required String password}) async {
    try {
      final response = await _api.post(
        ApiEndpoints.login,
        body: {"username": username, "password": password},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint("Login response: ${response.statusCode} $data");

        final accessToken = data['data']['access'];
        final userId = data['data']['user_id']?.toString();

        if (accessToken != null) {
          await SecureStorage.setToken(accessToken);
        }
        if (userId != null) {
          await SecureStorage.setUserId(userId);
        }

        _token = accessToken;
        _userId = userId;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Login error: $e");
      return false;
    }
  }

  Future<void> logout() async {
    _token = null;
    _userId = null;
    _username = null;
    await SecureStorage.clear();
    notifyListeners();
  }

  Future<void> loadSession() async {
    _token = await SecureStorage.token;
    _userId = await SecureStorage.userId;
    _username = await SecureStorage.username;
    notifyListeners();
  }
}
