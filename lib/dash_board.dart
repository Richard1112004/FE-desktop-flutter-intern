import 'package:desktop/side_bar/side_bar.dart';
import 'package:desktop/api/orders/orderMangement.dart';
import 'package:desktop/model/order/recent_order.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int totalOrders = 0;
  int todayOrders = 0;
  List<RecentOrder> recentOrders = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadOrderData();
  }

  Future<void> _loadOrderData() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final results = await Future.wait([
        OrderManagement.getOrderSummary(),
        OrderManagement.getTodayOrders(),
        OrderManagement.getRecentOrders(),
      ]);

      final orderSummary = results[0] as Map<String, dynamic>;
      final todayOrdersData = results[1] as Map<String, dynamic>;
      final recentOrdersData = results[2] as List<RecentOrder>;

      setState(() {
        totalOrders = orderSummary['data'] ?? 0;
        todayOrders = todayOrdersData['data'] ?? 0;
        recentOrders = recentOrdersData;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load order data: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 252, 252),
      body: SafeArea(
        child: Row(
          children: [
            // Sidebar
            Container(
              width: 250,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: const SideBar(selectedIndex: 0),
            ),
            // Main Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Dashboard",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _loadOrderData,
                          icon: const Icon(Icons.refresh),
                          tooltip: 'Refresh Data',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    if (errorMessage.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.error, color: Colors.red),
                            const SizedBox(width: 8),
                            Expanded(child: Text(errorMessage)),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryCard(
                            title: "Total Orders",
                            value: isLoading ? "..." : totalOrders.toString(),
                            percent: "100%",
                            isProfit: false,
                            isLoading: isLoading,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _SummaryCard(
                            title: "Total Profit",
                            value: "\$20",
                            percent: "20%",
                            isProfit: true,
                            isLoading: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _TodayOrderCard(
                            todayOrders: todayOrders,
                            isLoading: isLoading,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _RecentOrdersCard(
                            orders: recentOrders,
                            isLoading: isLoading,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String percent;
  final bool isProfit;
  final bool isLoading;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.percent,
    required this.isProfit,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            isLoading
                ? const SizedBox(height: 28, child: CircularProgressIndicator(
                  color: Colors.blue, strokeWidth: 2.0,
                ))
                : Text(
                    value,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            const SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.arrow_upward, color: Colors.green, size: 18),
                Text(
                  "$percent vs last 7 days",
                  style: const TextStyle(color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayOrderCard extends StatelessWidget {
  final int todayOrders;
  final bool isLoading;

  const _TodayOrderCard({required this.todayOrders, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Today Order",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            isLoading
                ? const SizedBox(height: 28, child: CircularProgressIndicator(
                  color: Colors.blue, strokeWidth: 2.0,
                ))
                : Text(
                    todayOrders.toString(),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            const SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.arrow_upward, color: Colors.green, size: 18),
                const Text(
                  "6% vs last day",
                  style: TextStyle(color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentOrdersCard extends StatelessWidget {
  final List<RecentOrder> orders;
  final bool isLoading;

  const _RecentOrdersCard({required this.orders, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Recent Orders",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            isLoading
                ? const Center(child: CircularProgressIndicator(
                  color: Colors.blue, strokeWidth: 2.0,
                ))
                : orders.isEmpty
                ? const Center(
                    child: Text(
                      "No recent orders",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : DataTable(
                    columns: const [
                      DataColumn(label: Text("ID")),
                      DataColumn(label: Text("CUSTOMER")),
                      DataColumn(label: Text("STATUS")),
                    ],
                    rows: orders.map((order) {
                      return DataRow(
                        cells: [
                          DataCell(Text(order.orderIdDisplay)),
                          DataCell(
                            FittedBox(
                              fit: BoxFit.contain,
                              child: Text(
                                order.customerEmail.split(
                                  '@',
                                )[0], // Show only username part
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              order.statusDisplayName,
                              style: TextStyle(
                                color: _getStatusColor(order.status),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'SHIPPED':
      case 'DELIVERED':
        return Colors.green;
      case 'PENDING':
        return Colors.orange;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
