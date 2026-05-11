import 'package:flutter/material.dart';

class AddWorkScreen extends StatefulWidget {
  const AddWorkScreen({super.key});

  @override
  State<AddWorkScreen> createState() => _AddWorkScreenState();
}

class _AddWorkScreenState extends State<AddWorkScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Work 📸"),
      ),

      body: const Center(
        child: Text("هنا رح تضيف أعمالك لاحقاً 🔥"),
      ),
    );
  }
}