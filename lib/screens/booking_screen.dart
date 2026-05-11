import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:table_calendar/table_calendar.dart';
import 'my_bookings.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDay = DateTime.now();
  TimeOfDay? selectedTime;
  bool isLoading = false;

  final List<Map<String, dynamic>> durations = [
    {"label": "30 min", "price": 20},
    {"label": "1 hour", "price": 35},
    {"label": "2 hours", "price": 60},
  ];

  int? selectedIndex;

  void onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() => selectedDay = day);
  }

  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  Future<void> confirmBooking() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        _showSnack("Please login first ❌", true);
        return;
      }

      if (selectedTime == null) {
        _showSnack("Select time ⏰", true);
        return;
      }

      if (selectedIndex == null) {
        _showSnack("Select duration ⏰", true);
        return;
      }

      final selectedDuration = durations[selectedIndex!];

      final date =
          "${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')}";

      final time = selectedTime!.format(context);

      setState(() => isLoading = true);

      final check = await FirebaseFirestore.instance
          .collection('bookings')
          .where('date', isEqualTo: date)
          .where('time', isEqualTo: time)
          .get();

      if (check.docs.isNotEmpty) {
        setState(() => isLoading = false);
        _showSnack("This time is already booked ⛔", true);
        return;
      }

      await FirebaseFirestore.instance.collection('bookings').add({
        'userId': user.uid,
        'email': user.email,
        'date': date,
        'time': time,
        'duration': selectedDuration['label'],
        'price': selectedDuration['price'],
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      setState(() => isLoading = false);

      if (!mounted) return;

      _showSnack("Booking confirmed 🎉", false);

      // 🔥 الحل النهائي (بدون شاشة بيضا)
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MyBookingsScreen(),
        ),
            (route) => false,
      );

    } catch (e) {
      setState(() => isLoading = false);
      _showSnack("Something went wrong ❌", true);

      debugPrint("BOOKING ERROR: $e");
    }
  }

  void _showSnack(String msg, bool error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book Session 📸")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TableCalendar(
              focusedDay: selectedDay,
              firstDay: DateTime.now(),
              lastDay: DateTime(2030),
              onDaySelected: onDaySelected,
              selectedDayPredicate: (day) =>
                  isSameDay(selectedDay, day),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: pickTime,
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFFF4D8D)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  selectedTime == null
                      ? "Select Time"
                      : selectedTime!.format(context),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select Duration",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: List.generate(durations.length, (i) {
                final item = durations[i];

                return ChoiceChip(
                  label: Text("${item['label']} - \$${item['price']}"),
                  selected: selectedIndex == i,
                  onSelected: (_) {
                    setState(() => selectedIndex = i);
                  },
                );
              }),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : confirmBooking,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Confirm Booking"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}