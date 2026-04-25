import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("My Profile", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Image & Name
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFFFD1DC), // Light Pink
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              "User Name",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text("user@email.com", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // Profile Options - Passing context to handle navigation
            _profileOption(context, Icons.shopping_bag_outlined, "My Orders"),
            _profileOption(context, Icons.favorite_border, "Wishlist"),
            _profileOption(context, Icons.location_on_outlined, "Shipping Address"),
            _profileOption(context, Icons.payment_outlined, "Payment Methods"),
            _profileOption(context, Icons.settings_outlined, "Settings"),
            const Divider(),
            // Logout option with red text
            _profileOption(context, Icons.logout, "Logout", textColor: Colors.red),
          ],
        ),
      ),
    );
  }

  // Updated helper method to include BuildContext
  Widget _profileOption(BuildContext context, IconData icon, String title, {Color textColor = Colors.black}) {
    return ListTile(
      leading: Icon(icon, color: textColor == Colors.red ? Colors.red : Colors.grey[700]),
      title: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        if (title == "Logout") {
          // Navigates back to Home and clears the navigation stack
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        } else {
          // You can add other navigation logic for "My Orders", etc., here later
          print("Tapped on $title");
        }
      },
    );
  }
}