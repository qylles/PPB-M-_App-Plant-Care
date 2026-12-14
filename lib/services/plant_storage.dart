import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/plant.dart';

class PlantStorage {
  static const String storageKey = 'plants';

  static Future<List<Plant>> getPlants() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(storageKey);

    if (data == null) return [];

    final List decoded = jsonDecode(data);

    return decoded
        .map((item) => Plant.fromJson(item))
        .toList();
  }

  static Future<void> savePlants(List<Plant> plants) async {
    final prefs = await SharedPreferences.getInstance();

    final data = plants.map((plant) => plant.toJson()).toList();

    await prefs.setString(storageKey, jsonEncode(data));
  }
}