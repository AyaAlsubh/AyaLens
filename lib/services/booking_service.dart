import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> addBooking({
    required String date,
    required String time,
  }) async {
    final user = _auth.currentUser;

    await _firestore.collection('bookings').add({
      'userId': user!.uid,
      'date': date,
      'time': time,
      'createdAt': DateTime.now(),
    });
  }
}