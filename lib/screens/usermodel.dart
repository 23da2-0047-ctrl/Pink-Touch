import 'package:firebase_auth/firebase_auth.dart';


// import 'user_model.dart'; 

class Authenticate {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. Firebase User
  UserModel? _userWithFirebaseUserUid(User? user) {
    
    return user != null ? UserModel(uid: user.uid) : null;
  }

  // 2. Sign in Anonymously
  Future<User?> signInAnonymously() async {
    try {
      UserCredential result = await _auth.signInAnonymously();
      User? user = result.user; 
      return user;
    } catch (err) {
      print(err.toString());
      return null;
    }
  }
}

// UserModel
class UserModel {
  final String uid;
  UserModel({required this.uid});
}