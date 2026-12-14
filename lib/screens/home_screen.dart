import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_storage.dart';
import 'add_plant_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  Future<void> openAddPlant() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddPlantScreen(),
      ),
    );

    if (result == true) loadPlants();
  }

  Future<void> waterPlant(Plant plant) async {
    plant.lastWatered = DateTime.now();
    await PlantStorage.savePlants(plants);
    await loadPlants();
  }

  @override
  Widget build(BuildContext context) {
    final needWater = plants.where((p) => p.needsWater).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PlantCare 🌱',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF476B4D),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: loadPlants,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Grow with love!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF365640),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Take care of your little green friends.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _statCard(
                    Icons.spa,
                    '${plants.length}',
                    'My Plants',
                    const Color(0xFFE5EFE1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statCard(
                    Icons.water_drop,
                    '${needWater.length}',
                    'Need Water',
                    const Color(0xFFE3EDF2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              "Today's Care",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (needWater.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'No plants need watering today. Great job!',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ...needWater.map(
              (plant) => Card(
                color: Colors.white,
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE5EFE1),
                    child: Icon(Icons.eco, color: Color(0xFF638568)),
                  ),
                  title: Text(plant.name),
                  subtitle: const Text('Time to water your plant'),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.water_drop,
                      color: Color(0xFF638568),
                    ),
                    onPressed: () => waterPlant(plant),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF638568),
                ),
                onPressed: openAddPlant,
                icon: const Icon(Icons.add),
                label: const Text('Add New Plant'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
    IconData icon,
    String number,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF638568), size: 28),
          const SizedBox(height: 12),
          Text(
            number,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFF365640),
            ),
          ),
          Text(label, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}