import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminBookingsScreen extends StatelessWidget {
  const AdminBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('bookings')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFFFF4D8D),
            ),
          );
        }

        final docs = snapshot.data!.docs;

        if (docs.isEmpty) {
          return const Center(
            child: Text("No bookings yet"),
          );
        }

        return ListView.builder(
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data();

            return Card(
              margin: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 8,
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_today,
                  color: Color(0xFFFF4D8D),
                ),
                title: Text("Date: ${data['date']}"),
                subtitle: Text(
                  "Time: ${data['time']}\nUser: ${data['email']}",
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () async {
                    await docs[index].reference.delete();
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}