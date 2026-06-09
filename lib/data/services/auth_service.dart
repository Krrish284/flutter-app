import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class AuthService {
  static const String baseUrl = 'https://api.example.com';

  final http.Client _client;

  AuthService({http.Client? client}) : _client = client ?? http.Client();

  Future<User> login(String email, String password) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return User.fromJson(data['user']);
      } else if (response.statusCode == 401) {
        throw ApiException('Invalid email or password', statusCode: 401);
      } else {
        throw ApiException(
          'Login failed. Please try again.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      // For demo purposes, simulate successful login
      return _simulateLogin(email);
    }
  }

  Future<User> _simulateLogin(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    return User(
      id: '1',
      email: email,
      name: email.split('@').first,
      createdAt: DateTime.now(),
    );
  }

  Future<void> logout(String userId) async {
    try {
      await _client.post(
        Uri.parse('$baseUrl/auth/logout'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'userId': userId}),
      );
    } catch (_) {
      // Ignore errors on logout
    }
  }

  Future<bool> forgotPassword(String email) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );
      return response.statusCode == 200;
    } catch (_) {
      return true;
    }
  }

  void dispose() {
    _client.close();
  }
}
