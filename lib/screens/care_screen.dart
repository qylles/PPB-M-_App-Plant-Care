import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_storage.dart';

class CareScreen extends StatefulWidget {
  const CareScreen({super.key});

  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  List<Plant> plants = [];

  @override
  void initState() {
    super.initState();
    loadPlants();
  }

  Future<void> loadPlants() async {
    final data = await PlantStorage.getPlants();
    if (!mounted) return;

    setState(() => plants = data);
  }

  Future<void> waterPlant(Plant plant) async {
    plant.lastWatered = DateTime.now();

    await PlantStorage.savePlants(plants);
    await loadPlants();
  }

  @override
  Widget build(BuildContext context) {
    final duePlants = plants.where((p) => p.needsWater).toList();
    final completedPlants = plants.where((p) => !p.needsWater).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Care Schedule',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Time to care!',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF365640),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Keep your plants happy and healthy.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 25),
          _sectionTitle('Need Water', duePlants.length),
          if (duePlants.isEmpty)
            const Text('All plants are well hydrated!'),
          ...duePlants.map(
            (plant) => _careTile(plant, true),
          ),
          const SizedBox(height: 25),
          _sectionTitle('Up to Date', completedPlants.length),
          if (completedPlants.isEmpty)
            const Text('No completed care yet.'),
          ...completedPlants.map(
            (plant) => _careTile(plant, false),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, int count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          CircleAvatar(
            radius: 15,
            backgroundColor: const Color(0xFFE5EFE1),
            child: Text('$count'),
          ),
        ],
      ),
    );
  }

  Widget _careTile(Plant plant, bool due) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE5EFE1),
          child: Icon(
            due ? Icons.water_drop : Icons.check_circle,
            color: const Color(0xFF638568),
          ),
        ),
        title: Text(
          plant.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          due
              ? 'Watering is due'
              : 'Next watering: ${plant.nextWatering.day}/${plant.nextWatering.month}',
        ),
        trailing: due
            ? IconButton(
                icon: const Icon(
                  Icons.check_circle_outline,
                  color: Color(0xFF638568),
                ),
                onPressed: () => waterPlant(plant),
              )
            : const Icon(
                Icons.check_circle,
                color: Color(0xFF638568),
              ),
      ),
    );
  }
}