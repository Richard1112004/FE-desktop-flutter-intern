import 'package:desktop/api/auth/loginAPI.dart';
import 'package:desktop/api/auth/token_manager.dart';

class AuthService {
  static AuthService? _instance;
  static AuthService get instance {
    _instance ??= AuthService._internal();
    return _instance!;
  }

  AuthService._internal();

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final isLoggedIn = await TokenManager.instance.isLoggedIn();
    if (!isLoggedIn) return false;

    // Check if token is expired
    final isExpired = await TokenManager.instance.isTokenExpired();
    return !isExpired;
  }

  /// Login user
  Future<Map<String, dynamic>> login(String email, String password) async {
    return await LoginAPI.login(email: email, password: password);
  }

  /// Logout user
  Future<void> logout() async {
    await TokenManager.instance.clearAuthData();
  }

  /// Get current user email
  Future<String?> getCurrentUserEmail() async {
    return await TokenManager.instance.getEmail();
  }

  /// Get current token
  Future<String?> getCurrentToken() async {
    return await TokenManager.instance.getToken();
  }

  /// Get auth headers for API calls
  Future<Map<String, String>> getAuthHeaders() async {
    return await TokenManager.instance.getAuthHeaders();
  }
}
