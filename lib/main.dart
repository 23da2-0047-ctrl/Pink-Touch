import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// All corrected relative project imports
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
import 'package:app1/screens/wrapper.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (kIsWeb) {
    // Google Chrome (Web) 
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDaxXHFojvdtenS1-5xNII0YIm3OogQBPc",
        authDomain: "pink-touch-fe7fc.firebaseapp.com",
        projectId: "pink-touch-fe7fc",
        storageBucket: "pink-touch-fe7fc.firebasestorage.app",
        messagingSenderId: "1058421367670",
        appId: "1:1058421367670:web:f9c98288a5974bb3d3d057", 
        measurementId: "G-5HQCQDP3GJ",
      ),
    );
  } else {
    // Emulator (Mobile) 
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDP2VqLKYkSKDGz0rVSIP27uEXZvjyiyyo", 
        appId: "1:685675914292:android:73008c63192ae4339d1661",
        messagingSenderId: "685675914292",
        projectId: "pink-touch-7d651",
        storageBucket: "pink-touch-7d651.firebasestorage.app", 
      ),
    );
  }

  runApp(const PinkTouchApp());
}

class PinkTouchApp extends StatelessWidget {
  const PinkTouchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pink Touch',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFF9B0D62),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Color(0xFF9B0D62),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B0D62)),
        useMaterial3: true,
      ),
      home: const HomePage(), 
      routes: {
        '/home': (context) => const HomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/cart': (context) => const CartPage(),
        '/product_listing': (context) => const ProductListingPage(),
        '/profile': (context) => const Wrapper(), 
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