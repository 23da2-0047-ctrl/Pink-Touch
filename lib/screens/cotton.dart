import 'package:flutter/material.dart';
import 'package:app1/screens/product_listing.dart';


class CottonPage extends StatefulWidget {
  const CottonPage({super.key});


  @override
  State<CottonPage> createState() => _CottonPageState();
}


class _CottonPageState extends State<CottonPage> {
  // 1. Your Product List
  final List<Product> cottonProducts = [
    Product(name: "Pure Cotton Dress", price: "Rs. 2,200.00", imagePath: 'assets/cotton/c1.jpg'),
    Product(name: "Cotton Summer Dress", price: "Rs. 4,500.00", imagePath: 'assets/cotton/c2.jpg'),
    Product(name: "Organic Cotton Dress", price: "Rs. 3,800.00", imagePath: 'assets/cotton/c3.jpg'),
    Product(name: "Cotton Blend Dress", price: "Rs. 4,100.00", imagePath: 'assets/cotton/c4.jpg'),
    Product(name: "Cotton short Dress", price: "Rs. 1,500.00", imagePath: 'assets/cotton/c5.jpg'),
    Product(name: "Cotton Stylish Dress", price: "Rs. 5,200.00", imagePath: 'assets/cotton/c6.jpg'),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "COTTON COLLECTION",
          style: TextStyle(color: Color.fromARGB(255, 82, 39, 151), fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // 2. Updated Cart Icon with Badge
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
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
                  "Breathable & Natural Fabrics",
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
                  itemCount: cottonProducts.length,
                  itemBuilder: (context, index) {
                    return _buildItemCard(context, cottonProducts[index]);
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
                // 3. Update State so the badge changes immediately
                setState(() {
                  globalCart.add(product);
                });


                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${product.name} added to cart!"),
                    duration: const Duration(seconds: 1),
                    backgroundColor: const Color(0xFF9B0D62),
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
