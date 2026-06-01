import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Imports Firebase to check the user session
import 'product_listing.dart';
import 'cart.dart';
import 'checkout.dart';
import 'home.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Looks up the actively logged-in user details from Firebase Auth
    final User? user = FirebaseAuth.instance.currentUser;

    // The previous border concept, updated for the JPG asset
    const Color highlightPink = Color(0xFFFFD1DC);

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
            
            // Profile Image (JPG Asset using direct Image.asset widget)
            Stack(
              alignment: Alignment.center,
              children: [
                // Outer decorative ring (Pink)
                Container(
                  width: 106, // Slightly larger than the image
                  height: 106,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: highlightPink,
                  ),
                ),
                // Inner clip area (holds the JPG)
                ClipOval(
                  child: Container(
                    width: 100, // Match desired image size
                    height: 100,
                    color: Colors.white, // Background if image fails to load
                    child: Image.asset(
                      'assets/face4.png', // THE JPG ASSET
                      fit: BoxFit.cover, // Ensures image covers the circle without stretching
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback: This is what shows if the asset configuration is wrong.
                        return const Icon(Icons.broken_image, color: Colors.grey);
                      },
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // DYNAMIC: Displays the registered User Name from Firebase, defaults to 'User Name' if empty
            Text(
              user?.displayName ?? "User Name",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            
            // DYNAMIC: Displays the registered Email from Firebase, defaults to 'user@email.com' if empty
            Text(
              user?.email ?? "user@email.com", 
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Profile Options (Navigation already integrated)
            _profileOption(context, Icons.shopping_bag_outlined, "My Orders"),
            _profileOption(context, Icons.favorite_border, "SHOP NOW"),
            _profileOption(context, Icons.location_on_outlined, "Shipping Address"),
            _profileOption(context, Icons.payment_outlined, "Payment Methods"),
            _profileOption(context, Icons.settings_outlined, "Settings"),
            
            const SizedBox(height: 30),
            const Divider(),
            
            // Logout Button (Clears the cloud authentication session)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    // 1. Clears out the user session inside Firebase database completely
                    await FirebaseAuth.instance.signOut();

                    // 2. Clear route layers and drop them back to a fresh home screen
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomePage()),
                        (route) => false,
                      );
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text("Logout", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // The helper method remains the same, handling the specific styling for "SHOP NOW"
  Widget _profileOption(BuildContext context, IconData icon, String title) {
    bool isShopNow = title == "SHOP NOW";

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: isShopNow ? Colors.red : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: isShopNow ? Colors.white : Colors.grey[700],
          ),
          title: Text(
            title,
            style: TextStyle(
              color: isShopNow ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: isShopNow ? Colors.white : Colors.black54,
          ),
          onTap: () {
            if (isShopNow) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProductListingPage()),
              );
            } else if (title == "My Orders") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            } else if (title == "Shipping Address" || title == "Payment Methods") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CheckoutPage()),
              );
            }
          },
        ),
      ),
    );
  }
}