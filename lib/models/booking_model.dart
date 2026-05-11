import 'package:cloud_firestore/cloud_firestore.dart';
class BookingModel {
  final String? id;
  final String userId;
  final String email;
  final String date;
  final String time;

  BookingModel({
    this.id,
    required this.userId,
    required this.email,
    required this.date,
    required this.time,
  });

  // عند تحويل البيانات من السيرفر (Firestore)
  factory BookingModel.fromFirestore(Map<String, dynamic> data, String id) {
    return BookingModel(
      id: id,
      userId: data['userId'] ?? '',
      email: data['email'] ?? '',
      date: data['date'] ?? '',
      time: data['time'] ?? '',
    );
  }

  // عند إرسال البيانات للسيرفر
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'email': email,
      'date': date,
      'time': time,
      'status': 'pending', // ⭐ مهم جدًا
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}