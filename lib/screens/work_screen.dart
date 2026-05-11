import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'booking_screen.dart';
import 'login_screen.dart'; // إذا عندك صفحة لوج إن

class WorkScreen extends StatelessWidget {
  const WorkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Photographer 📸"),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 👩 Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  )
                ],
              ),
              child: Column(
                children: const [

                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04",
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Aya Lens",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "Professional Photographer 📸",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "About Me",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "I am a professional photographer specializing in capturing emotions, weddings, studio shoots, and outdoor photography. My goal is to turn moments into memories.",
            ),

            const SizedBox(height: 20),

            const ListTile(
              leading: Icon(Icons.location_on, color: Color(0xFFFF4D8D)),
              title: Text("Irbid, Jordan"),
              subtitle: Text("Available for travel"),
            ),

            const ListTile(
              leading: Icon(Icons.attach_money, color: Color(0xFFFF4D8D)),
              title: Text("Prices"),
              subtitle: Text("Studio: 50JD\nOutdoor: 70JD\nWedding: 200JD"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Services",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: const [
                Chip(label: Text("Studio")),
                Chip(label: Text("Outdoor")),
                Chip(label: Text("Wedding")),
                Chip(label: Text("Kids")),
              ],
            ),

            const SizedBox(height: 30),

            // 🔘 Book Button (LOGIN CHECK)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final user = FirebaseAuth.instance.currentUser;

                  if (user == null) {
                    // ❌ مش مسجل دخول
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  } else {
                    // ✅ مسجل دخول
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BookingScreen(),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF4D8D),
                ),
                child: const Text("Book Now 📅"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}