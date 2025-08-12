import 'package:desktop/side_bar/side_bar.dart';
import 'package:desktop/api/customer/customer_management.dart';
import 'package:desktop/model/user/user_full_info.dart';
import 'package:desktop/model/order/order_info.dart';
import 'package:desktop/model/products/product.dart';
import 'package:desktop/model/payment/payment.dart';
import 'package:flutter/material.dart';

class CustomerDetail extends StatefulWidget {
  final int? userId;

  const CustomerDetail({super.key, this.userId});

  @override
  State<CustomerDetail> createState() => _CustomerDetailState();
}

class _CustomerDetailState extends State<CustomerDetail>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late CustomerManagement customerApi;

  UserFullInfo? userInfo;
  List<OrderInfo> orders = [];
  Map<int, List<Product>> orderProducts = {};
  Map<int, List<Payment>> productPayments = {};
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    customerApi = CustomerManagement();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    // Use default user ID 1 if none provided for testing
    final userId = widget.userId ?? 1;
    print('Loading data for user ID: $userId');

    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
        // Clear cached payments when refreshing
        productPayments.clear();
      });

      print('Starting to load user data...');

      // Load user details
      print('Loading user details...');
      final user = await customerApi.getUserByIdFromAPI(userId);
      print('User loaded: $user');

      // Load user orders
      print('Loading user orders...');
      final userOrders = await customerApi.getUserOrders(userId);
      print('Orders loaded: ${userOrders.length}');

      // Load products for each order
      print('Loading products for orders...');
      Map<int, List<Product>> productsMap = {};
      for (final order in userOrders) {
        try {
          print('Loading products for order: ${order.orderId}');
          final products = await customerApi.getOrderProducts(order.orderId);
          productsMap[order.orderId] = products;
          print(
            'Products loaded for order ${order.orderId}: ${products.length}',
          );
        } catch (e) {
          print('Error loading products for order ${order.orderId}: $e');
          productsMap[order.orderId] = [];
        }
      }

      print('All data loaded successfully');
      setState(() {
        userInfo = user;
        orders = userOrders;
        orderProducts = productsMap;
        isLoading = false;
      });
    } catch (e) {
      print('Error in _loadUserData: $e');
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  Future<void> _loadPaymentsForProduct(int installmentPlanId) async {
    // Remove the cache check to always reload payments when expanded
    try {
      final payments = await customerApi.getPaymentsByInstallmentPlanId(
        installmentPlanId,
      );
      setState(() {
        productPayments[installmentPlanId] = payments;
      });
    } catch (e) {
      print(
        'Error loading payments for installment plan $installmentPlanId: $e',
      );
      setState(() {
        productPayments[installmentPlanId] = [];
      });
    }
  }

  Color getPaymentStatusColor(String status) {
    switch (status.toUpperCase()) {
      case "PAID":
        return Colors.green;
      case "PENDING":
        return Colors.orange;
      case "OVERDUE":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case "SHIPPED":
        return Colors.green;
      case "CANCELLED":
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  List<OrderInfo> getFilteredOrders(int tabIndex) {
    switch (tabIndex) {
      case 1: // Pending
        return orders.where((order) => order.isPending).toList();
      case 2: // Completed/Shipped
        return orders.where((order) => order.isShipped).toList();
      case 3: // Canceled
        return orders.where((order) => order.isCancelled).toList();
      default: // All
        return orders;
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
              child: const SideBar(selectedIndex: 2),
            ),

            // Main Content
            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    )
                  : errorMessage.isNotEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error, size: 48, color: Colors.red),
                          const SizedBox(height: 16),
                          Text(
                            'Error: $errorMessage',
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadUserData,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.arrow_back),
                                tooltip: 'Back',
                              ),
                              const Text(
                                "Customer Detail",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: _loadUserData,
                                icon: const Icon(Icons.refresh),
                                tooltip: 'Refresh',
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Top Card
                          if (userInfo != null)
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 40,
                                      backgroundColor: Colors.cyan,
                                      child: Text(
                                        userInfo!.displayName.isNotEmpty
                                            ? userInfo!.displayName[0]
                                                  .toUpperCase()
                                            : 'U',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            userInfo!.displayName,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            userInfo!.email,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text("Contact Number"),
                                          const SizedBox(height: 4),
                                          Text(
                                            userInfo!.formattedPhone,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text("Address"),
                                          const SizedBox(height: 4),
                                          Text(
                                            userInfo!.fullAddress,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            "Total Orders: ${orders.length}",
                                          ),
                                          Text(
                                            "Shipped: ${orders.where((o) => o.isShipped).length}",
                                          ),
                                          Text(
                                            "Cancelled: ${orders.where((o) => o.isCancelled).length}",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          const SizedBox(height: 20),

                          // Tabs
                          TabBar(
                            controller: _tabController,
                            labelColor: Colors.blue,
                            unselectedLabelColor: Colors.black,
                            tabs: const [
                              Tab(text: "All Orders"),
                              Tab(text: "Pending"),
                              Tab(text: "Shipped"),
                              Tab(text: "Cancelled"),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Orders with expandable product list
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            height: 600,
                            child: TabBarView(
                              controller: _tabController,
                              children: List.generate(4, (tabIndex) {
                                final filteredOrders = getFilteredOrders(
                                  tabIndex,
                                );

                                if (filteredOrders.isEmpty) {
                                  return const Center(
                                    child: Text('No orders found'),
                                  );
                                }

                                return Column(
                                  children: [
                                    // Header
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      child: Row(
                                        children: const [
                                          Expanded(
                                            child: Text(
                                              "ORDER ID",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "CREATED",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "TOTAL",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "STATUS",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 40),
                                        ],
                                      ),
                                    ),
                                    const Divider(height: 1),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: filteredOrders.length,
                                        itemBuilder: (context, index) {
                                          final order = filteredOrders[index];
                                          final products =
                                              orderProducts[order.orderId] ??
                                              [];

                                          return ExpansionTile(
                                            tilePadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                ),
                                            childrenPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 8,
                                                ),
                                            title: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    '#${order.orderId}',
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    order.formattedDate,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    order.formattedTotal,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    order.status,
                                                    style: TextStyle(
                                                      color: getStatusColor(
                                                        order.status,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                    255,
                                                    253,
                                                    252,
                                                    252,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            vertical: 8,
                                                          ),
                                                      child: Row(
                                                        children: const [
                                                          Expanded(
                                                            child: Text(
                                                              "NAME",
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              "DESCRIPTION",
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              "PRICE",
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Divider(),
                                                    ...products.map((product) {
                                                      // Use product.id as installmentPlanId for demo
                                                      final installmentPlanId =
                                                          product
                                                              .installmentPlanId;
                                                      final payments =
                                                          productPayments[installmentPlanId] ??
                                                          [];

                                                      return ExpansionTile(
                                                        onExpansionChanged: (expanded) {
                                                          if (expanded) {
                                                            _loadPaymentsForProduct(
                                                              installmentPlanId,
                                                            );
                                                          }
                                                        },
                                                        title: Row(
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                product.name,
                                                                style: const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Text(
                                                                product
                                                                    .shortDescription,
                                                                style:
                                                                    const TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                    ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Text(
                                                                product
                                                                    .formattedPrice,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        children: [
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.all(
                                                                  8,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color: Colors
                                                                  .grey[50],
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    8,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .grey[300]!,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  'Payment History (${payments.length})',
                                                                  style: const TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        14,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 8,
                                                                ),
                                                                if (payments
                                                                    .isNotEmpty) ...[
                                                                  Row(
                                                                    children: const [
                                                                      Expanded(
                                                                        child: Text(
                                                                          'Payment ID',
                                                                          style: TextStyle(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                          'Amount',
                                                                          style: TextStyle(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                          'Due Date',
                                                                          style: TextStyle(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                          'Paid Date',
                                                                          style: TextStyle(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                          'Status',
                                                                          style: TextStyle(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                12,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Divider(),
                                                                  ...payments
                                                                      .map(
                                                                        (
                                                                          payment,
                                                                        ) => Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                            vertical:
                                                                                4,
                                                                          ),
                                                                          child: Row(
                                                                            children: [
                                                                              Expanded(
                                                                                child: Text(
                                                                                  '#${payment.id}',
                                                                                  style: const TextStyle(
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Text(
                                                                                  '\$${payment.amount.toStringAsFixed(2)}',
                                                                                  style: const TextStyle(
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Text(
                                                                                  payment.dueDate,
                                                                                  style: const TextStyle(
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Text(
                                                                                  payment.paidDate ??
                                                                                      'N/A',
                                                                                  style: const TextStyle(
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Text(
                                                                                  payment.status,
                                                                                  style: TextStyle(
                                                                                    fontSize: 12,
                                                                                    color: getPaymentStatusColor(
                                                                                      payment.status,
                                                                                    ),
                                                                                    fontWeight: FontWeight.bold,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      )
                                                                      .toList(),
                                                                ] else
                                                                  const Text(
                                                                    'No payments found for this product',
                                                                    style: TextStyle(
                                                                      fontStyle:
                                                                          FontStyle
                                                                              .italic,
                                                                      color: Colors
                                                                          .grey,
                                                                      fontSize:
                                                                          12,
                                                                    ),
                                                                  ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    }).toList(),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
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
