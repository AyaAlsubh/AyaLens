import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'main_navigation.dart';
import 'booking_gate.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService auth = AuthService();
  bool isLoading = false;
  bool showPassword = false;

  // ✅ تسجيل دخول مع رسائل خطأ واضحة
  void login() async {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      _showSnack("⚠️ Please enter email and password", isError: true);
      return;
    }

    setState(() => isLoading = true);

    try {
      await auth.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (!mounted) return;

      // ✅ الانتقال لصفحة Book بعد تسجيل الدخول
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BookingGate()),

      );
    } on Exception catch (e) {
      setState(() => isLoading = false);
      _showSnack(_parseError(e.toString()), isError: true);
    }
  }

  // ✅ تسجيل حساب مع navigation
  void register() async {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      _showSnack("⚠️ Please enter email and password", isError: true);
      return;
    }

    if (passwordController.text.length < 6) {
      _showSnack("⚠️ Password must be at least 6 characters", isError: true);
      return;
    }

    setState(() => isLoading = true);

    try {
      await auth.register(
        emailController.text.trim(),
        passwordController.text,
      );

      if (!mounted) return;

      _showSnack("✅ Account created! Welcome!");
      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigation()),
      );
    } on Exception catch (e) {
      setState(() => isLoading = false);
      _showSnack(_parseError(e.toString()), isError: true);
    }
  }

  // 🧹 تحويل رسائل Firebase لرسائل مفهومة
  String _parseError(String error) {
    if (error.contains("user-not-found")) return "❌ No account with this email";
    if (error.contains("wrong-password")) return "❌ Wrong password";
    if (error.contains("email-already-in-use")) return "❌ Email already registered";
    if (error.contains("invalid-email")) return "❌ Invalid email address";
    if (error.contains("weak-password")) return "❌ Password is too weak";
    if (error.contains("network-request-failed")) return "❌ No internet connection";
    return "❌ Something went wrong. Try again.";
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF4D8D), Color(0xFFFFA6C9), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 📸 أيقونة
                  const Icon(Icons.camera_alt, size: 60, color: Color(0xFFFF4D8D)),
                  const SizedBox(height: 10),

                  const Text(
                    "Aya Lens",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF4D8D),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Login to book your session",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 28),

                  // 📧 Email
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Email",
                      prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFFF4D8D)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: Color(0xFFFF4D8D)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔒 Password
                  TextField(
                    controller: passwordController,
                    obscureText: !showPassword,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: const Icon(Icons.lock_outlined, color: Color(0xFFFF4D8D)),
                      suffixIcon: IconButton(
                        icon: Icon(
                          showPassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () => setState(() => showPassword = !showPassword),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: Color(0xFFFF4D8D)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 🔘 زر Login
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF4D8D),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text("Login", style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 🔘 زر Create Account
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: isLoading ? null : register,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFFF4D8D)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        "Create Account",
                        style: TextStyle(color: Color(0xFFFF4D8D), fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}