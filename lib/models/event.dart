import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String title;
  final DateTime date;
  final String location;
  final String category;
  final String userId;

  Event({
    this.id = '',
    required this.title,
    required this.date,
    required this.location,
    required this.category,
    required this.userId,
  });

  factory Event.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return Event(
      id: doc.id,
      title: data['title'] ?? 'No Title',
      date: (data['date'] as Timestamp).toDate(),
      location: data['location'] ?? 'No Location',
      category: data['category'] ?? 'General',
      userId: data['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'date': Timestamp.fromDate(date),
      'location': location,
      'category': category,
      'userId': userId,
    };
  }
}
