import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import '../utils/api_endpoints.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();

  // Register User
  Future<Map<String, dynamic>> register(
      String name, String email, String password, String role) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.register),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      final data = jsonDecode(response.body);
      
      if (response.statusCode == 201) {
        return {'success': true, 'message': data['message']};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Registration failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error. Please try again later.'};
    }
  }

  // Login User
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Store JWT Token securely
        await _storage.write(key: 'jwt_token', value: data['token']);
        
        // Return success and user data
        return {
          'success': true,
          'user': UserModel.fromJson(data['user']),
        };
      } else {
        return {'success': false, 'message': data['message'] ?? 'Login failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error. Check your connection.'};
    }
  }

  // Logout
  Future<void> logout() async {
    await _storage.delete(key: 'jwt_token');
  }

  // Get token (to check if user is logged in)
  Future<String?> getToken() async {
    return await _storage.read(key: 'jwt_token');
  }
}
