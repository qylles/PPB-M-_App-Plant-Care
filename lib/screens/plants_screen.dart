import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_storage.dart';
import 'add_plant_screen.dart';
import 'plant_detail_screen.dart';
class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key});

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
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

  Future<void> deletePlant(String id) async {
    plants.removeWhere((plant) => plant.id == id);
    await PlantStorage.savePlants(plants);
    await loadPlants();
  }

  Future<void> openForm([Plant? plant]) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddPlantScreen(plant: plant),
      ),
    );

    if (result == true) loadPlants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Plants',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF638568),
        foregroundColor: Colors.white,
        onPressed: () => openForm(),
        child: const Icon(Icons.add),
      ),
      body: plants.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.spa_outlined, size: 65, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Your garden is still empty.'),
                  Text('Add your first plant!'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(18),
              itemCount: plants.length,
              itemBuilder: (context, index) {
                final plant = plants[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                      onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlantDetailScreen(
                                plant: plants[index],
                              ),
                            ),
                          );
                        },
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE5EFE1),
                      child: Icon(
                        Icons.eco,
                        color: Color(0xFF638568),
                      ),
                    ),
                    title: Text(
                      plant.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${plant.type} • ${plant.location}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          openForm(plant);
                        } else if (value == 'delete') {
                          deletePlant(plant.id);
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit'),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}