import 'package:shared_preferences/shared_preferences.dart';

class TokenManager {
  static const String _tokenKey = 'auth_token';
  static const String _userEmailKey = 'user_email';
  static const String _loginTimeKey = 'login_time';

  static TokenManager? _instance;
  static TokenManager get instance {
    _instance ??= TokenManager._internal();
    return _instance!;
  }

  TokenManager._internal();

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Save authentication data
  Future<void> saveAuthData({
    required String token,
    required String email,
  }) async {
    await init();
    await _prefs!.setString(_tokenKey, token);
    await _prefs!.setString(_userEmailKey, email);
    await _prefs!.setInt(_loginTimeKey, DateTime.now().millisecondsSinceEpoch);
  }

  /// Get stored token
  Future<String?> getToken() async {
    await init();
    // print('Fetching token from SharedPreferences ${_prefs!.getString(_tokenKey)}');
    return _prefs!.getString(_tokenKey);
  }

  /// Get stored email
  Future<String?> getEmail() async {
    await init();
    return _prefs!.getString(_userEmailKey);
  }

  /// Get login time
  Future<DateTime?> getLoginTime() async {
    await init();
    final timestamp = _prefs!.getInt(_loginTimeKey);
    return timestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(timestamp)
        : null;
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Check if token is expired (you can set your own expiration logic)
  Future<bool> isTokenExpired() async {
    final loginTime = await getLoginTime();
    if (loginTime == null) return true;

    // Assuming token expires after 1 hour (adjust as needed)
    final expirationTime = loginTime.add(const Duration(hours: 1));
    return DateTime.now().isAfter(expirationTime);
  }

  /// Clear all stored authentication data
  Future<void> clearAuthData() async {
    await init();
    await _prefs!.remove(_tokenKey);
    await _prefs!.remove(_userEmailKey);
    await _prefs!.remove(_loginTimeKey);
  }

  /// Get authorization headers for API calls
  Future<Map<String, String>> getAuthHeaders() async {
    final token = await getToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'accept': '*/*',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }
}
