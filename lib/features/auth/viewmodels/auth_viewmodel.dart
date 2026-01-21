import 'package:flutter/material.dart';
import '../services/auth_manager.dart';
import '../../../core/models/user.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthManager _authManager = AuthManager();

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authManager.login(email, password);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
    String name,
    String email,
    String password,
    String role,
    String? phone,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authManager.register(name, email, password, role, phone);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _authManager.logout();
    notifyListeners();
  }

  Future<User?> getCurrentUser() async {
    return await _authManager.getCurrentUser();
  }
}
