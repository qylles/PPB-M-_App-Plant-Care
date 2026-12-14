
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/plant.dart';

class PlantStorage {
  static final CollectionReference<Map<String, dynamic>> plantsCollection =
      FirebaseFirestore.instance.collection('plants');

  static Future<List<Plant>> getPlants() async {
    final snapshot = await plantsCollection.get();

    return snapshot.docs.map((doc) {
      return Plant.fromJson({
        ...doc.data(),
        'id': doc.id,
      });
    }).toList();
  }

  static Future<void> savePlants(List<Plant> plants) async {
    final snapshot = await plantsCollection.get();
    final batch = FirebaseFirestore.instance.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    for (final plant in plants) {
      final doc = plantsCollection.doc(plant.id);
      batch.set(doc, plant.toJson());
    }

    await batch.commit();
  }
}
