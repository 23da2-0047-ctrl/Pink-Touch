import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background color for the whole screen
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120.0),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          // Removed nested SafeArea; PreferredSize + AppBar handles this better
          flexibleSpace: Center(
            child: Container(
              margin: const EdgeInsets.only(top: 15, left: 15, right: 15), // Adjusted for status bar
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 161, 35, 79),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Image.asset(
                  'assets/logo.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Text(
                "Discover your Style.. Feel the Difference",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'monospace', // Matches your Figma text style
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  _buildScrollImage('assets/f1.jpg'),
                  const SizedBox(height: 15),
                  _buildScrollImage('assets/f2.jpg'),
                  const SizedBox(height: 15),
                  _buildScrollImage('assets/f3.jpg'),
                  const SizedBox(height: 15),
                  _buildScrollImage('assets/f2.png'),
                  const SizedBox(height: 100), // Space for bottom bar
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 130,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 240, 233, 240),
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/product_listing'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFFB0124A), // Consistent with logo color
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Start Shopping",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/login'),
                  child: const Text("Sign In", style: TextStyle(color: Colors.blue)),
                ),
                const Text("  |  "),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/register'),
                  child: const Text("Create Account", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScrollImage(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30), // Rounded corners like Figma
      child: Image.asset(
        path,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 200,
          color: Colors.grey[200],
          child: const Icon(Icons.broken_image, size: 50),
        ),
      ),
    );
  }
}