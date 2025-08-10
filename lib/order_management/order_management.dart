import 'package:desktop/order_management/order_detail.dart';
import 'package:desktop/side_bar/side_bar.dart';
import 'package:desktop/api/orders/orderMangement.dart' as OrderAPI;
import 'package:desktop/model/order/order_info.dart';
import 'package:flutter/material.dart';

class OrderManagement extends StatefulWidget {
  const OrderManagement({super.key});

  @override
  State<OrderManagement> createState() => _OrderManagementState();
}

class _OrderManagementState extends State<OrderManagement>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<OrderInfo> allOrders = [];
  List<OrderInfo> filteredOrders = [];
  bool isLoading = true;
  String errorMessage = '';
  String searchQuery = '';

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
    super.initState();
    _loadOrders();
  }

  void _onTabChanged() {
    _filterOrdersByStatus();
  }

  Future<void> _loadOrders() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final orders = await OrderAPI.OrderManagement.getAllOrderDetails();

      setState(() {
        allOrders = orders;
        isLoading = false;
      });

      _filterOrdersByStatus();
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load orders: $e';
        isLoading = false;
      });
    }
  }

  void _filterOrdersByStatus() {
    String selectedStatus;
    switch (_tabController.index) {
      case 0:
        selectedStatus = 'PENDING';
        break;
      case 1:
        selectedStatus = 'SHIPPED';
        break;
      case 2:
        selectedStatus = 'CANCELLED';
        break;
      default:
        selectedStatus = 'PENDING';
    }

    setState(() {
      filteredOrders = allOrders.where((order) {
        bool matchesStatus = order.status.toUpperCase() == selectedStatus;
        bool matchesSearch =
            searchQuery.isEmpty ||
            order.orderIdDisplay.toLowerCase().contains(
              searchQuery.toLowerCase(),
            ) ||
            order.email.toLowerCase().contains(searchQuery.toLowerCase());
        return matchesStatus && matchesSearch;
      }).toList();
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      searchQuery = query;
    });
    _filterOrdersByStatus();
  }

  Future<void> _updateOrderStatus(int orderId, String newStatus) async {
    try {
      // Use the actual API call to update order status
      await OrderAPI.OrderManagement.updateOrderStatus(orderId, newStatus);

      // Update locally after successful API call
      setState(() {
        final orderIndex = allOrders.indexWhere(
          (order) => order.orderId == orderId,
        );
        if (orderIndex != -1) {
          // Create a new OrderInfo with updated status
          final updatedOrder = OrderInfo(
            orderId: allOrders[orderIndex].orderId,
            createdAt: allOrders[orderIndex].createdAt,
            total: allOrders[orderIndex].total,
            status: newStatus,
            email: allOrders[orderIndex].email,
          );
          allOrders[orderIndex] = updatedOrder;
        }
      });
      _filterOrdersByStatus();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Order #$orderId status updated to $newStatus successfully',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update order status: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showStatusMenu(
    BuildContext context,
    OrderInfo order,
    Offset tapPosition,
  ) {
    final List<String> statusOptions = ['PENDING', 'SHIPPED', 'CANCELLED'];

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        tapPosition.dx,
        tapPosition.dy,
        tapPosition.dx + 1,
        tapPosition.dy + 1,
      ),
      items: statusOptions.map((String status) {
        return PopupMenuItem<String>(
          value: status,
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: _getStatusColor(status),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(_getStatusDisplayName(status)),
            ],
          ),
        );
      }).toList(),
    ).then((String? selectedStatus) {
      if (selectedStatus != null && selectedStatus != order.status) {
        _updateOrderStatus(order.orderId, selectedStatus);
      }
    });
  }

  String _getStatusDisplayName(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Pending';
      case 'SHIPPED':
        return 'Shipped';
      case 'CANCELLED':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Widget buildTable(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.blue, strokeWidth: 2.0),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          children: [
            Text(errorMessage, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadOrders, child: const Text('Retry')),
          ],
        ),
      );
    }

    if (filteredOrders.isEmpty) {
      return const Center(child: Text('No orders found'));
    }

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
          DataColumn(label: Text("STATUS")),
          DataColumn(label: Text("")),
        ],
        rows: filteredOrders.map((order) {
          return DataRow(
            cells: [
              DataCell(
                Text(
                  order.orderIdDisplay,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => OrderDetail(orderId: order.orderId)),
                ),
              ),
              DataCell(
                Text(
                  order.formattedDate,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              DataCell(
                Text(
                  order.customerName,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              DataCell(
                Text(
                  order.formattedTotal,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              DataCell(
                GestureDetector(
                  onTapDown: (TapDownDetails details) {
                    _showStatusMenu(context, order, details.globalPosition);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(order.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: _getStatusColor(order.status).withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          order.statusDisplayName,
                          style: TextStyle(
                            color: _getStatusColor(order.status),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: 16,
                          color: _getStatusColor(order.status),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              DataCell(
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.blue),
                  onPressed: _loadOrders,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Colors.orange;
      case 'SHIPPED':
      case 'SHIPPING':
        return Colors.blue;
      case 'DELIVERED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Text("Showing"),
            const SizedBox(width: 8),
            Text("${filteredOrders.length}"),
            const Text(" orders"),
          ],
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Order Management",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _loadOrders,
                          icon: const Icon(Icons.refresh),
                          tooltip: 'Refresh Orders',
                        ),
                      ],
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
                            onChanged: _onSearchChanged,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              hintText: "Search by order id or customer email",
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: Colors.blue,
                                  width: 2.0,
                                ),
                              ),
                              isDense: true,
                            ),
                            cursorColor: Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Total: ${filteredOrders.length} orders',
                          style: const TextStyle(fontWeight: FontWeight.w500),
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

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
