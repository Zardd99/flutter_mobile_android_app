import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/api_constants.dart';

class ApiService {
  final http.Client _client = http.Client();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> _getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<http.Response> _request(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final token = await _getToken();
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Origin': 'http://localhost:3000', // Or your Flutter app origin
      'Access-Control-Request-Method': method,
      'Access-Control-Request-Headers': 'Content-Type, Authorization',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl$endpoint');

    switch (method.toUpperCase()) {
      case 'GET':
        return await _client.get(uri, headers: headers);
      case 'POST':
        return await _client.post(
          uri,
          headers: headers,
          body: body != null ? jsonEncode(body) : null,
        );
      case 'PUT':
        return await _client.put(
          uri,
          headers: headers,
          body: body != null ? jsonEncode(body) : null,
        );
      case 'DELETE':
        return await _client.delete(uri, headers: headers);
      default:
        throw Exception('Unsupported HTTP method');
    }
  }

  Future<http.Response> get(String endpoint) async {
    return await _request('GET', endpoint);
  }

  Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    return await _request('POST', endpoint, body: body);
  }

  Future<http.Response> put(String endpoint, Map<String, dynamic> body) async {
    return await _request('PUT', endpoint, body: body);
  }

  Future<http.Response> delete(String endpoint) async {
    return await _request('DELETE', endpoint);
  }
}
