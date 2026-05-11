import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
import 'booking_screen.dart';
import 'admin_dashboard.dart';

class BookingGate extends StatelessWidget {
  const BookingGate({super.key});

  static const String adminEmail = "ayaalsubh17@gmail.com";

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;

        // ❌ مش مسجل دخول
        if (user == null) {
          return const LoginScreen();
        }

        // 👑 Admin
        if (user.email?.trim().toLowerCase() == adminEmail) {
          return const AdminDashboard();
        }

        // 👤 User عادي → مباشرة للحجز
        return const BookingScreen();
      },
    );
  }
}