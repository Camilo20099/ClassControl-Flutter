import 'package:flutter/material.dart';

import '../../../core/network/api_client.dart';
import '../data/auth_service.dart';
import '../domain/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? user;
  bool loading = false;
  String? error;

  bool get isAuthenticated => user != null;

  Future<bool> login({required String username, required String password}) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      user = await _authService.login(username, password);
      ApiClient.instance.setToken(user?.token);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> register(Map<String, dynamic> payload) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      user = await _authService.register(payload);
      ApiClient.instance.setToken(user?.token);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void logout() {
    user = null;
    ApiClient.instance.setToken(null);
    notifyListeners();
  }
}
