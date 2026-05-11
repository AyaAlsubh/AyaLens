import 'package:flutter/material.dart';

class PhotographerProfileScreen extends StatefulWidget {
  const PhotographerProfileScreen({super.key});

  @override
  State<PhotographerProfileScreen> createState() =>
      _PhotographerProfileScreenState();
}

class _PhotographerProfileScreenState
    extends State<PhotographerProfileScreen> {

  final name = TextEditingController(text: "Aya Lens");
  final bio = TextEditingController(
      text: "Professional Photographer 📸");

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: name,
            decoration: const InputDecoration(
              labelText: "Photographer Name",
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: bio,
            decoration: const InputDecoration(
              labelText: "Bio",
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Profile Updated ✅"),
                ),
              );
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }
}