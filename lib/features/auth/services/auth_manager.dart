import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/models/user.dart';
import '../models/auth_models.dart';
import 'auth_service.dart';

class AuthManager {
  final AuthService _authService = AuthService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<AuthResponse> login(String email, String password) async {
    final request = LoginRequest(email: email, password: password);
    final response = await _authService.login(request);
    await _saveToken(response.token);
    await _saveUser(response.user);
    return response;
  }

  Future<AuthResponse> register(
    String name,
    String email,
    String password,
    String role,
    String? phone,
  ) async {
    final request = RegisterRequest(
      name: name,
      email: email,
      password: password,
      role: role,
      phone: phone,
    );
    final response = await _authService.register(request);
    await _saveToken(response.token);
    await _saveUser(response.user);
    return response;
  }

  Future<void> logout() async {
    await _storage.delete(key: 'token');
    await _storage.delete(key: 'user');
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<User?> getCurrentUser() async {
    final userJson = await _storage.read(key: 'user');
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  Future<void> _saveToken(String token) async {
    await _storage.write(key: 'token', value: token);
  }

  Future<void> _saveUser(User user) async {
    await _storage.write(key: 'user', value: jsonEncode(user.toJson()));
  }
}
