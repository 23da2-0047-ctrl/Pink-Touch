import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'authenticate.dart';
import 'profile.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // If the connection is active and we find user data, they are logged in!
        if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;
          if (user == null) {
            return const Authenticate();
          } else {
            return const ProfilePage();
          }
        }
        
        // Visual buffer screen while checking initial Firebase state connection
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFA50044)),
            ),
          ),
        );
      },
    );
  }
}