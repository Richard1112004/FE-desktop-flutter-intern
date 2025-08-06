import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Row(
          children: [
            // Sidebar
            Container(
              width: 250,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/logo.png', width: 200),
                    _menuItem(Icons.dashboard_customize, "Dashboard", true),
                    _menuItem(Icons.shopping_cart, "Order Management", false),
                    _menuItem(Icons.people, "Customers", false),
                    const Text(
                      "Products",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    _menuItem(Icons.add_circle_outline, "Add Products", false),
                    _menuItem(Icons.list_alt, "Product List", false),
                  ],
                ),
              ),
            ),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Dashboard",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: const [
                        Expanded(
                          child: _SummaryCard(
                            title: "Total Orders",
                            value: "1",
                            percent: "100%",
                            isProfit: false,
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: _SummaryCard(
                            title: "Total Profit",
                            value: "\$20",
                            percent: "20%",
                            isProfit: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: const [
                        Expanded(child: _TodayOrderCard()),
                        SizedBox(width: 20),
                        Expanded(child: _RecentOrdersCard()),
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

  Widget _menuItem(IconData icon, String title, bool selected) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.grey[200] : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(title),
        onTap: () {},
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String percent;
  final bool isProfit;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.percent,
    required this.isProfit,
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
            Text(
              value,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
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
  const _TodayOrderCard();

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
            const Text(
              "1",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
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
  const _RecentOrdersCard();

  @override
  Widget build(BuildContext context) {
    final orders = [
      {
        "id": "#1",
        "customer": "Phuc Hung",
        "status": "Shipped",
        "total": "\$999.29",
      },
    ];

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
            DataTable(
              columns: const [
                DataColumn(label: Text("ID")),
                DataColumn(label: Text("CUSTOMER")),
                DataColumn(label: Text("STATUS")),
                DataColumn(label: Text("TOTAL")),
              ],
              rows: orders.map((order) {
                return DataRow(
                  cells: [
                    DataCell(Text(order["id"]!)),
                    DataCell(
                      SizedBox(
                        width: 50, // Chiều rộng mong muốn
                        child: Text(order["customer"]!),
                      ),
                    ),
                    DataCell(
                      Text(
                        order["status"]!,
                        style: TextStyle(
                          color: order["status"] == "Completed"
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ),
                    DataCell(Text(order["total"]!)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
