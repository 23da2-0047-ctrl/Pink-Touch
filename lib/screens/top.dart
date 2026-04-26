import 'package:flutter/material.dart';
// Ensure this import matches your product_listing.dart location
import 'package:app1/screens/product_listing.dart';

class TopPage extends StatefulWidget {
  const TopPage({super.key});

  @override
  State<TopPage> createState() => _TopPageState();
}

class _TopPageState extends State<TopPage> {
  // 1. Updated List for Top items
  final List<Product> topProducts = [
    Product(name: "Linen Baggy", price: "Rs. 3,200.00", imagePath: 'assets/top/t1.jpg'),
    Product(name: "Cotton Fit", price: "Rs. 2,800.00", imagePath: 'assets/top/t2.jpg'),
    Product(name: "Design Baggy", price: "Rs. 2,600.00", imagePath: 'assets/top/t3.jpg'),
    Product(name: "Formal Top", price: "Rs. 3,200.00", imagePath: 'assets/top/t4.jpg'),
    Product(name: "Cotton Baggy Top", price: "Rs. 3,900.00", imagePath: 'assets/top/t5.jpg'),
    Product(name: "Formal Strip Top", price: "Rs. 2,850.00", imagePath: 'assets/top/t6.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "TOP DESIGNS",
          style: TextStyle(color: Color.fromARGB(255, 82, 39, 15), fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Updated Shopping Cart Badge Logic with Async Navigation
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
                onPressed: () async {
                  // Navigates and waits for the user to return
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
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/ab3.png',
              fit: BoxFit.cover,
            ),
          ),

          Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                color: const Color(0xFFFFD1DC).withOpacity(0.8),
                child: const Text(
                  "Find your perfect fit",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontStyle: FontStyle.italic, fontWeight: FontWeight.w500),
                ),
              ),
              
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(15),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemCount: topProducts.length,
                  itemBuilder: (context, index) {
                    return _buildItemCard(context, topProducts[index]);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(BuildContext context, Product product) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                product.imagePath,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.image, color: Colors.grey),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            product.price,
            style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          
          SizedBox(
            width: double.infinity,
            height: 35,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 71, 6, 84),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                padding: EdgeInsets.zero,
              ),
              onPressed: () {
                setState(() {
                  globalCart.add(product);
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${product.name} added to cart!"),
                    duration: const Duration(seconds: 1),
                    backgroundColor: const Color(0xFF9B0D62),
                    action: SnackBarAction(
                      label: "VIEW CART",
                      textColor: Colors.white,
                      onPressed: () async {
                        await Navigator.pushNamed(context, '/cart');
                        setState(() {});
                      },
                    ),
                  ),
                );
              },
              child: const Text(
                "Add to Cart", 
                style: TextStyle(fontSize: 11, color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }
}