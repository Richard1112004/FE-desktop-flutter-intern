import 'dart:convert';
import 'package:desktop/model/user/user_full_info.dart';
import 'package:desktop/model/order/order_info.dart';
import 'package:desktop/model/products/product.dart';
import 'package:desktop/model/payment/payment.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../model/user/user_info.dart';

class CustomerManagement {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'https://eed0dc378a15.ngrok-free.app/api/v1';
  static const String usersEndpoint = '/user/all';
  static const String userByIdEndpoint = '/user';
  static const String ordersEndpoint = '/orders/all';
  static const String orderProductsEndpoint = '/orders/products';
  static const String paymentEndpoint = '/payment';

  Future<List<UserInfo>> getAllUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$usersEndpoint'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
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

  Future<UserFullInfo?> getUserByIdFromAPI(int id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      print('Token: $savedToken');
      print('Requesting user ID: $id');

      final response = await http.get(
        Uri.parse('$baseUrl$userByIdEndpoint/$id'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        print('User data: ${jsonData['data']}');

        if (jsonData['status'] == 200 && jsonData['data'] != null) {
          return UserFullInfo.fromJson(jsonData['data']);
        } else {
          throw Exception('API returned error: ${jsonData['message']}');
        }
      } else {
        throw Exception('Failed to load user: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getUserByIdFromAPI: $e');
      throw Exception('Error fetching user by ID: $e');
    }
  }

  Future<List<OrderInfo>> getUserOrders(int userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      print('Getting orders for user: $userId');

      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/$userId'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );
      print('Orders response status: ${response.statusCode}');
      print('Orders response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['status'] == 200 && jsonData['data'] != null) {
          final List<dynamic> ordersData = jsonData['data'];
          print('Processing ${ordersData.length} orders');
          return ordersData.map((orderData) {
            print('Order data: $orderData');
            return OrderInfo.fromJson(orderData);
          }).toList();
        } else {
          throw Exception('API returned error: ${jsonData['message']}');
        }
      } else {
        throw Exception('Failed to load orders: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getUserOrders: $e');
      throw Exception('Error fetching user orders: $e');
    }
  }

  Future<List<Product>> getOrderProducts(int orderId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');

      final response = await http.get(
        Uri.parse('$baseUrl$orderProductsEndpoint/$orderId'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['status'] == 200 && jsonData['data'] != null) {
          final List<dynamic> productsData = jsonData['data'];
          print('productsData: $productsData');
          return productsData
              .map((productData) => Product.fromJson(productData))
              .toList();
        } else {
          throw Exception('API returned error: ${jsonData['message']}');
        }
      } else {
        throw Exception(
          'Failed to load order products: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching order products: $e');
    }
  }

  Future<List<Payment>> getPaymentsByInstallmentPlanId(
    int installmentPlanId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      print('Getting payments for installment plan: $installmentPlanId');

      final response = await http.get(
        Uri.parse('$baseUrl$paymentEndpoint/$installmentPlanId'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );
      print('Payments response status: ${response.statusCode}');
      print('Payments response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['status'] == 200 && jsonData['data'] != null) {
          final List<dynamic> paymentsData = jsonData['data'];
          print('Processing ${paymentsData.length} payments');
          return paymentsData.map((paymentData) {
            print('Payment data: $paymentData');
            return Payment.fromJson(paymentData);
          }).toList();
        } else {
          throw Exception('API returned error: ${jsonData['message']}');
        }
      } else {
        throw Exception('Failed to load payments: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getPaymentsByInstallmentPlanId: $e');
      throw Exception('Error fetching payments: $e');
    }
  }
}
