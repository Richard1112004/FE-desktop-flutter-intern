import 'package:desktop/customer/customer_management.dart';
import 'package:desktop/dash_board.dart';
import 'package:desktop/order_management/order_management.dart';
import 'package:desktop/product/add_product.dart';
import 'package:desktop/product/product_management.dart';
import 'package:flutter/material.dart';

class SideBar extends StatefulWidget {
  final int selectedIndex;
  const SideBar({Key? key, this.selectedIndex = 0}) : super(key: key);

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  Widget _menuItem(
    IconData icon,
    String title,
    int index,
    StatefulWidget? page,
    BuildContext context,
  ) {
    bool isSelected = widget.selectedIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.grey[200] : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(title),
        onTap: () {
          if (page != null && !isSelected) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/logo.png', width: 200),
          _menuItem(
            Icons.dashboard_customize,
            "Dashboard",
            0,
            DashboardPage(),
            context,
          ),
          _menuItem(
            Icons.shopping_cart,
            "Order Management",
            1,
            OrderManagement(),
            context,
          ),
          _menuItem(Icons.people, "Customers", 2, CustomerManagement(), context),
          const Text("Products", style: TextStyle(fontWeight: FontWeight.bold)),
          _menuItem(Icons.add_circle_outline, "Add Products", 3, AddProduct(), context),
          _menuItem(Icons.list_alt, "Product List", 4, ProductManagement(), context),
        ],
      ),
    );
  }
}
