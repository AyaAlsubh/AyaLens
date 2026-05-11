import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // إنشاء حساب
  Future<UserCredential> register(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // تسجيل دخول
  Future<UserCredential> login(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // تسجيل خروج
  Future<void> logout() async {
    await _auth.signOut();
  }

  // المستخدم الحالي
  User? getCurrentUser() {
    return _auth.currentUser;
  }
}