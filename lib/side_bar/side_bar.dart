import 'package:flutter/material.dart';

class SideBar extends StatelessWidget {
  const SideBar({Key? key}) : super(key: key);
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

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/logo.png', width: 200),
          _menuItem(Icons.dashboard_customize, "Dashboard", true),
          _menuItem(Icons.shopping_cart, "Order Management", false),
          _menuItem(Icons.people, "Customers", false),
          const Text("Products", style: TextStyle(fontWeight: FontWeight.bold)),
          _menuItem(Icons.add_circle_outline, "Add Products", false),
          _menuItem(Icons.list_alt, "Product List", false),
        ],
      ),
    );
  }
}
