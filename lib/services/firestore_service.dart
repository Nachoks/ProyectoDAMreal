import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'; // Necesario para debugPrint

class FirestoreService {
  final CollectionReference eventsCollection =
      FirebaseFirestore.instance.collection('events');

  //Borrar Evento
  Future<void> deleteEvent(String eventId) async {
    try {
      await eventsCollection.doc(eventId).delete();
      debugPrint("Evento con ID $eventId eliminado de Firestore.");
    } catch (e) {
      debugPrint("Error al intentar borrar el evento: $e");
      rethrow;
    }
  }

  //Obtener Categorias
  Future<List<String>> getCategoryNames() async {
    try {
      final querySnapshot =
          await FirebaseFirestore.instance.collection('categories').get();

      return querySnapshot.docs
          .map((doc) => doc.data()['name'] as String)
          .toList();
    } catch (e) {
      debugPrint('Error fetching categories: $e');
      return ['Charla', 'Coloquio', 'Workshop'];
    }
  }
}
