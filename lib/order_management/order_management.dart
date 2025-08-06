import 'package:desktop/order_management/order_detail.dart';
import 'package:desktop/side_bar/side_bar.dart';
import 'package:flutter/material.dart';

class OrderManagement extends StatefulWidget {
  const OrderManagement({super.key});

  @override
  State<OrderManagement> createState() => _OrderManagementState();
}

class _OrderManagementState extends State<OrderManagement>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> orders = List.generate(10, (index) {
    return {
      "id": "#6548",
      "created": "2 min ago",
      "customer": "Joseph Wheeler",
      "total": "\$654",
      "profit": "\$154",
      "status": "Pending",
    };
  });

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  Widget buildTable(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dataRowColor: MaterialStateProperty.resolveWith<Color?>((
          Set<MaterialState> states,
        ) {
          return Colors.white;
        }),
        columnSpacing: 30,
        columns: const [
          DataColumn(label: Text("ORDER ID")),
          DataColumn(label: Text("CREATED")),
          DataColumn(label: Text("CUSTOMER")),
          DataColumn(label: Text("TOTAL")),
          DataColumn(label: Text("PROFIT")),
          DataColumn(label: Text("STATUS")),
          DataColumn(label: Text("")),
        ],
        rows: orders.map((order) {
          return DataRow(
            cells: [
              DataCell(Text(order["id"]!, style: const TextStyle(fontWeight: FontWeight.w500)),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const OrderDetail(),
                ),
              ),),
              DataCell(Text(order["created"]!, style: const TextStyle(fontWeight: FontWeight.w500))),
              DataCell(Text(order["customer"]!, style: const TextStyle(fontWeight: FontWeight.w500))),
              DataCell(Text(order["total"]!, style: const TextStyle(fontWeight: FontWeight.w500))),
              DataCell(Text(order["profit"]!, style: const TextStyle(fontWeight: FontWeight.w500))),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade100,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text("Pending", style: TextStyle(color: Colors.orange)),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: Colors.orange,
                      ),
                    ],
                  ),
                ),
              ),
              DataCell(const Icon(Icons.refresh, color: Color.fromARGB(255, 1, 1, 1))),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Text("Showing"),
            const SizedBox(width: 8),
            DropdownButton<int>(
              value: 10,
              items: [10, 20, 50]
                  .map((e) => DropdownMenuItem(value: e, child: Text("$e")))
                  .toList(),
              onChanged: (value) {},
            ),
            const Text(" of 50"),
          ],
        ),
        Row(
          children: List.generate(5, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: index == 0
                      ? Colors.blue
                      : Colors.transparent,
                  foregroundColor: index == 0 ? Colors.white : Colors.black,
                  minimumSize: const Size(36, 36),
                ),
                child: Text("${index + 1}"),
              ),
            );
          }),
        ),
      ],
    );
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
              child: const SideBar(selectedIndex: 1),
            ),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Order Management",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tabs
                    TabBar(
                      controller: _tabController,
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.black,
                      tabs: const [
                        Tab(text: "Pending"),
                        Tab(text: "Completed"),
                        Tab(text: "Cancelled"),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Search + Filter
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white, // màu nền nhẹ
                              hintText: "Search by order id",
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.filter_alt_outlined),
                          label: const Text("Filter by date range"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade200,
                            foregroundColor: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // DataTable
                    buildTable(context),
                    const SizedBox(height: 20),

                    // Pagination
                    buildPagination(),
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
