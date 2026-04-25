import 'package:flutter/material.dart';

// Use consistent package imports for all screens
import 'package:app1/screens/home.dart';
import 'package:app1/screens/login.dart';
import 'package:app1/screens/register.dart';
import 'package:app1/screens/cart.dart';
import 'package:app1/screens/product_listing.dart';
import 'package:app1/screens/profile.dart';
import 'package:app1/screens/checkout.dart';
import 'package:app1/screens/pant.dart';
import 'package:app1/screens/skirt.dart';
import 'package:app1/screens/top.dart';
import 'package:app1/screens/cotton.dart';
import 'package:app1/screens/denim.dart';
import 'package:app1/screens/party.dart';

void main() {
  runApp(const PinkTouchApp());
}

class PinkTouchApp extends StatelessWidget {
  const PinkTouchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pink Touch',
      initialRoute: '/', 
      routes: {
        '/': (context) => const HomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/cart': (context) => const CartPage(),
        '/product_listing': (context) => const ProductListingPage(),
        '/profile': (context) => const ProfilePage(),
        '/checkout': (context) => const CheckoutPage(),
        '/pant': (context) => const PantPage(), 
        '/skirt': (context) => const SkirtPage(),
        '/top': (context) => const TopPage(),
        '/cotton': (context) => const CottonPage(),
        '/denim': (context) => const DenimPage(),
        '/party': (context) => const PartyPage(),
      },
    );
  }
}