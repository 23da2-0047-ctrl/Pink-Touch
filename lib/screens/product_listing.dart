import 'package:flutter/material.dart';

// The Model and Global Cart
class Product {
  final String name;
  final String price;
  final String imagePath;
  Product({required this.name, required this.price, required this.imagePath});
}

// Global list to store items across all screens
List<Product> globalCart = [];

class ProductListingPage extends StatefulWidget {
  const ProductListingPage({super.key});

  @override
  State<ProductListingPage> createState() => _ProductListingPageState();
}

class _ProductListingPageState extends State<ProductListingPage> {
  // 1. Your Product Data
  final List<Product> myProducts = [
    Product(name: "Short Cotton Dress", price: "Rs. 4,500.00", imagePath: 'assets/cotton/c1.jpg'),
    Product(name: "Floral Long Skirs", price: "Rs. 4,850.00", imagePath: 'assets/skirt/s1.jpg'),
    Product(name: "Glitter Maxi", price: "Rs. 12,500.00", imagePath: 'assets/party/7.png'),
    Product(name: "Cotton Fit", price: "Rs. 2,800.00", imagePath: 'assets/top/t2.jpg'),
    Product(name: "Denim Wide Leg", price: "Rs. 4,900.00", imagePath: 'assets/denim/d3.jpg'),
    Product(name: "Linen Pant", price: "Rs. 2,900.00", imagePath: 'assets/pant/p1.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "NEW ARRIVALS",
          style: TextStyle(color: Color.fromARGB(255, 155, 13, 98), fontWeight: FontWeight.bold),
        ),
        actions: [
          // Updated Shopping Cart Icon with Badge and Navigation
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
                onPressed: () async {
                  // Navigates to cart and waits for user to return
                  await Navigator.pushNamed(context, '/cart');
                  // Refreshes the badge count when returning
                  setState(() {});
                },
              ),
              if (globalCart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${globalCart.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/ab3.png', fit: BoxFit.cover),
          ),
          Column(
            children: [
              _buildCategoryFilter(context),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(15),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemCount: myProducts.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(context, myProducts[index]);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(BuildContext context) {
    final List<Map<String, String>> categories = [
      {"name": "Home", "route": "/product_listing"},
      {"name": "Tops", "route": "/top"},
      {"name": "Pants", "route": "/pant"},
      {"name": "Skirts", "route": "/skirt"},
      {"name": "Party", "route": "/party"},
      {"name": "Cotton", "route": "/cotton"},
      {"name": "Denim", "route": "/denim"},
    ];

    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          String name = categories[index]["name"]!;
          bool isAll = name == "All";
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: ActionChip(
              backgroundColor: isAll ? Colors.red : const Color(0xFFE1BEE7),
              label: Text(name, style: TextStyle(color: isAll ? Colors.white : Colors.black)),
              onPressed: () => Navigator.pushNamed(context, categories[index]["route"]!),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(product.imagePath, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, maxLines: 1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 4),
                Text(product.price, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                    onPressed: () {
                      setState(() {
                        globalCart.add(product);
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${product.name} added to cart!"),
                          duration: const Duration(seconds: 1),
                          backgroundColor: const Color(0xFFA50044),
                          action: SnackBarAction(
                            label: "VIEW CART",
                            textColor: Colors.white,
                            onPressed: () async {
                              await Navigator.pushNamed(context, '/cart');
                              setState(() {}); // Refresh if they come back from SnackBar click
                            },
                          ),
                        ),
                      );
                    },
                    child: const Text("Add to Cart", style: TextStyle(color: Colors.white, fontSize: 11)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}