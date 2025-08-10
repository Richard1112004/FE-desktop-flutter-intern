import 'package:desktop/customer/customer_detail.dart';
import 'package:desktop/side_bar/side_bar.dart';
import 'package:desktop/api/customer/customer_management.dart' as api;
import 'package:desktop/model/user/user_info.dart';
import 'package:flutter/material.dart';

class CustomerManagement extends StatefulWidget {
  const CustomerManagement({super.key});

  @override
  State<CustomerManagement> createState() => _CustomerManagementState();
}

class _CustomerManagementState extends State<CustomerManagement> {
  late api.CustomerManagement customerApi;
  List<UserInfo> customers = [];
  List<UserInfo> filteredCustomers = [];
  bool isLoading = true;
  String errorMessage = '';
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    customerApi = api.CustomerManagement();
    _loadCustomers();
  }

  Future<void> _loadCustomers() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final users = await customerApi.getAllUsers();
      setState(() {
        customers = users;
        filteredCustomers = users;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  void _searchCustomers(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredCustomers = customers;
      } else {
        filteredCustomers = customers
            .where(
              (user) =>
                  user.displayName.toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  user.email.toLowerCase().contains(query.toLowerCase()) ||
                  user.displayPhone.toLowerCase().contains(query.toLowerCase())
            )
            .toList();
      }
    });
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
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          "Customers",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _loadCustomers,
                          icon: const Icon(Icons.refresh),
                          tooltip: 'Refresh',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Search bar
                    TextField(
                      controller: searchController,
                      onChanged: _searchCustomers,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Search customers...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Customer Table
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : errorMessage.isNotEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.error,
                                      size: 48,
                                      color: Colors.red,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Error: $errorMessage',
                                      style: const TextStyle(color: Colors.red),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 16),
                                    ElevatedButton(
                                      onPressed: _loadCustomers,
                                      child: const Text('Retry'),
                                    ),
                                  ],
                                ),
                              )
                            : filteredCustomers.isEmpty
                            ? const Center(child: Text('No customers found'))
                            : ListView.separated(
                                itemCount: filteredCustomers.length,
                                separatorBuilder: (_, __) =>
                                    const Divider(height: 1),
                                itemBuilder: (context, index) {
                                  final customer = filteredCustomers[index];
                                  return ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: Colors.cyan,
                                      child: Text(
                                        customer.displayName.isNotEmpty
                                            ? customer.displayName[0]
                                                  .toUpperCase()
                                            : 'U',
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      customer.displayName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(customer.email),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(customer.formattedPhone),
                                        const SizedBox(width: 20),
                                        Text('ID: ${customer.id}'),
                                        const SizedBox(width: 20),
                                        IconButton(
                                          onPressed: () {},
                                          icon: const Icon(Icons.edit_outlined),
                                        ),
                                      ],
                                    ),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              CustomerDetail(userId: customer.id),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Pagination
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text("Showing"),
                            const SizedBox(width: 8),
                            Text("${filteredCustomers.length}"),
                            const Text(" customers"),
                          ],
                        ),
                        if (filteredCustomers.isNotEmpty)
                          Text("Total: ${customers.length} customers"),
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

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
