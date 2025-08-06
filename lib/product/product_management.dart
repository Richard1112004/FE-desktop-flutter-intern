import 'package:desktop/product/product_detail.dart';
import 'package:desktop/side_bar/side_bar.dart';
import 'package:flutter/material.dart';

class ProductManagement extends StatefulWidget {
  const ProductManagement({super.key});

  @override
  State<ProductManagement> createState() => _ProductManagementState();
}

class _ProductManagementState extends State<ProductManagement> {
  final List<Map<String, dynamic>> products = List.generate(10, (index) {
    return {
      "product": [
        "Handmade Pouch",
        "Smartwatch E2",
        "Smartwatch E1",
        "Headphone G1 Pro",
        "Iphone X",
        "Puma Shoes",
        "Imac 2021",
        "Nike Shoes",
        "Lego Car",
        "Skincare Alia 1",
      ][index],
      "variants": [
        "2 Variants",
        "2 Variants",
        "3 Variants",
        "1 Variants",
        "4 Variants",
        "3 Variants",
        "1 Variants",
        "3 Variants",
        "2 Variants",
        "3 Variants",
      ][index],
      "sku": [
        "302012",
        "302011",
        "302002",
        "301901",
        "301900",
        "301881",
        "301643",
        "301600",
        "301555",
        "301002",
      ][index],
      "stock": [10, 204, 48, 401, 120, 432, 0, 347, 299, 38][index],
      "price": [
        121.0,
        590.0,
        125.0,
        348.0,
        607.0,
        234.0,
        760.0,
        400.0,
        812.0,
        123.0,
      ][index],
      "status": [
        "Low Stock",
        "Published",
        "Published",
        "Published",
        "Published",
        "Published",
        "Out of Stock",
        "Published",
        "Published",
        "Published",
      ][index],
    };
  });

  Color getStatusColor(String status) {
    if (status == "Published") return Colors.green;
    if (status == "Low Stock") return Colors.orange;
    return Colors.red;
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
              child: const SideBar(selectedIndex: 4),
            ),
            // Main Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    const Text(
                      "Product list",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Dashboard > Product List",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 20),

                    // Search and Buttons
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              hintText: "Search product...",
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
                          icon: const Icon(Icons.add),
                          label: const Text("Add Product"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.filter_alt_outlined),
                          label: const Text("Filters"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Table Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      color: Colors.grey.shade100,
                      child: Row(
                        children: const [
                          SizedBox(width: 40, child: Text("Select")),
                          Expanded(flex: 2, child: Text("Product")),
                          Expanded(child: Text("SKU")),
                          Expanded(child: Text("Stock")),
                          Expanded(child: Text("Price")),
                          Expanded(child: Text("Status")),
                          SizedBox(width: 80, child: Text("Action")),
                        ],
                      ),
                    ),

                    // Table
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListView.separated(
                          itemCount: products.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Checkbox(value: false, onChanged: (_) {}),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product["product"],
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          product["variants"],
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(child: Text(product["sku"])),
                                  Expanded(
                                    child: Text(product["stock"].toString()),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "\$${product["price"].toStringAsFixed(2)}",
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: getStatusColor(
                                          product["status"],
                                        ).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        product["status"],
                                        style: TextStyle(
                                          color: getStatusColor(
                                            product["status"],
                                          ),
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 80,
                                    child: Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit_outlined),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const ProductDetail(),
                                              ),
                                            );
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete_outline,
                                          ),
                                          onPressed: () {},
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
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
                            DropdownButton<int>(
                              value: 10,
                              items: [10, 20, 50]
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text("$e"),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {},
                            ),
                            const Text(" from 100"),
                          ],
                        ),
                        Row(
                          children: List.generate(5, (index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  backgroundColor: index == 0
                                      ? Colors.blue
                                      : Colors.transparent,
                                  foregroundColor: index == 0
                                      ? Colors.white
                                      : Colors.black,
                                  minimumSize: const Size(36, 36),
                                ),
                                child: Text("${index + 1}"),
                              ),
                            );
                          }),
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
