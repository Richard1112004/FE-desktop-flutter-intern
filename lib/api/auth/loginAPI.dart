import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class LoginAPI {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'localhost:8080/app/api/v1';
  static const String loginEndpoint = '/auth/admin/login';

  // Key for storing token in SharedPreferences
  static const String tokenKey = 'auth_token';
  static const String userEmailKey = 'user_email';

  /// Login method to authenticate admin user
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final url = Uri.parse('$baseUrl$loginEndpoint');

      final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

      final body = json.encode({'email': email, 'password': password});

      final response = await http.post(url, headers: headers, body: body);

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        // Login successful, save token
        final token = responseData['data'] as String;
        await saveToken(token);
        await saveUserEmail(email);
        print('Login successful, token saved: $token');
        return {
          'success': true,
          'message': responseData['message'],
          'token': token,
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  /// Save token to SharedPreferences
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);
    // print('Token saved to SharedPreferences: $token');
  }

  /// Get saved token from SharedPreferences
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(tokenKey);
  }

  /// Save user email to SharedPreferences
  static Future<void> saveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(userEmailKey, email);
  }

  /// Get saved user email from SharedPreferences
  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(userEmailKey);
  }

  /// Check if user is logged in (has valid token)
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Logout user by clearing stored data
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(tokenKey);
    await prefs.remove(userEmailKey);
  }

  /// Get authorization header for API calls
  static Future<Map<String, String>> getAuthHeaders() async {
    final token = await getToken();
    if (token != null) {
      return {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
    }
    return {'Content-Type': 'application/json'};
  }

  /// Validate token by making a test API call
  static Future<bool> validateToken() async {
    try {
      final token = await getToken();
      if (token == null) return false;

      // You can add a validation endpoint here if available
      // For now, we'll just check if token exists and is not empty
      return token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
