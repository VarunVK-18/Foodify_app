import 'package:firebase_auth/firebase_auth.dart';

class AuthManage {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signup(String userEmail, String userPass) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: userEmail,
        password: userPass,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print("Signup error: ${e.message}");
      rethrow;
    }
  }

  Future<User?> signin(String userEmail, String userPass) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: userEmail,
        password: userPass,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print("Signin error: ${e.message}");
      rethrow;
    }
  }

  Future<void> signout() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
