import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/user/user_info.dart';

class CustomerManagement {
  static const String baseUrl = 'https://0c03d0cc7562.ngrok-free.app/api/v1';
  static const String usersEndpoint = '/user/all';

  Future<List<UserInfo>> getAllUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$usersEndpoint'),
        headers: {
          'accept': '*/*',
          'Authorization': 'Bearer $savedToken',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['status'] == 200 && jsonData['data'] != null) {
          final List<dynamic> usersData = jsonData['data'];
          return usersData
              .map((userData) => UserInfo.fromJson(userData))
              .toList();
        } else {
          throw Exception('API returned error: ${jsonData['message']}');
        }
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  Future<UserInfo?> getUserById(int id) async {
    try {
      final users = await getAllUsers();
      return users.firstWhere(
        (user) => user.id == id,
        orElse: () => throw Exception('User not found'),
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<UserInfo>> searchUsersByName(String query) async {
    try {
      final users = await getAllUsers();
      return users
          .where(
            (user) =>
                user.name.toLowerCase().contains(query.toLowerCase()) ||
                user.email.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    } catch (e) {
      throw Exception('Error searching users: $e');
    }
  }
}
