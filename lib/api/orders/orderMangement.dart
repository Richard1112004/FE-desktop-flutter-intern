import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:desktop/model/order/recent_order.dart';
import 'package:desktop/model/order/order_info.dart';
import 'package:desktop/model/order/customer_by_order_id.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OrderManagement {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'https://eed0dc378a15.ngrok-free.app/api/v1';
  static const String ordersEndpoint = '/orders';

  // Get order summary
  static Future<Map<String, dynamic>> getOrderSummary() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/summarize'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to get order summary: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting order summary: $e');
    }
  }

  // Get today's orders
  static Future<Map<String, dynamic>> getTodayOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/today'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception(
          'Failed to get today\'s orders: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error getting today\'s orders: $e');
    }
  }

  // Get recent orders
  static Future<List<RecentOrder>> getRecentOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/recent'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> ordersData = responseData['data'] ?? [];
        // print('Recent orders data: $ordersData');
        return ordersData
            .map((orderJson) => RecentOrder.fromJson(orderJson))
            .toList();
      } else {
        throw Exception('Failed to get recent orders: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting recent orders: $e');
    }
  }

  // Get all order details
  static Future<List<OrderInfo>> getAllOrderDetails() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/all-details'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> ordersData = responseData['data'] ?? [];

        return ordersData
            .map((orderJson) => OrderInfo.fromJson(orderJson))
            .toList();
      } else {
        throw Exception(
          'Failed to get all order details: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error getting all order details: $e');
    }
  }

  // Update order status
  static Future<Map<String, dynamic>> updateOrderStatus(
    int orderId,
    String status,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.put(
        Uri.parse('$baseUrl$ordersEndpoint/$orderId/status?status=$status'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception(
          'Failed to update order status: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error updating order status: $e');
    }
  }

  // Get order details by order ID
  static Future<CustomerByOrderId> getOrderDetails(int orderId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedToken = prefs.getString('auth_token');
      final response = await http.get(
        Uri.parse('$baseUrl$ordersEndpoint/order-details/$orderId'),
        headers: {'accept': '*/*', 'Authorization': 'Bearer $savedToken'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData['status'] == 200 && responseData['data'] != null) {
          return CustomerByOrderId.fromJson(responseData['data']);
        } else {
          throw Exception('API returned error: ${responseData['message']}');
        }
      } else {
        throw Exception('Failed to get order details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting order details: $e');
    }
  }

  // Mock method for testing with sample data
  // static Future<List<RecentOrder>> getMockRecentOrders() async {
  //   await Future.delayed(const Duration(milliseconds: 500));

  //   final mockData = [
  //     {
  //       "orderId": 1,
  //       "customerName": "hung.nguyenkhmt22@hcmut.edu.vn",
  //       "status": "SHIPPED",
  //     },
  //     {
  //       "orderId": 23,
  //       "customerName": "hung.nguyenkhmt22@hcmut.edu.vn",
  //       "status": "PENDING",
  //     },
  //     {
  //       "orderId": 24,
  //       "customerName": "hung.nguyenkhmt22@hcmut.edu.vn",
  //       "status": "PENDING",
  //     },
  //   ];

  //   return mockData
  //       .map((orderJson) => RecentOrder.fromJson(orderJson))
  //       .toList();
  // }

  // Mock method for testing with detailed order data
  // static Future<List<OrderInfo>> getMockAllOrders() async {
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   return OrderInfo.getMockOrders();
  // }
}
