import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_storage.dart';

class AddPlantScreen extends StatefulWidget {
  final Plant? plant;

  const AddPlantScreen({super.key, this.plant});

  @override
  State<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen> {
  final nameController = TextEditingController();
  final typeController = TextEditingController();
  final locationController = TextEditingController();

  int wateringInterval = 3;

  @override
  void initState() {
    super.initState();

    if (widget.plant != null) {
      nameController.text = widget.plant!.name;
      typeController.text = widget.plant!.type;
      locationController.text = widget.plant!.location;
      wateringInterval = widget.plant!.wateringInterval;
    }
  }

  Future<void> savePlant() async {
    if (nameController.text.trim().isEmpty ||
        typeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in required fields')),
      );
      return;
    }

    final plants = await PlantStorage.getPlants();

    if (widget.plant == null) {
      plants.add(
        Plant(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: nameController.text.trim(),
          type: typeController.text.trim(),
          location: locationController.text.trim(),
          wateringInterval: wateringInterval,
          lastWatered: DateTime.now(),
        ),
      );
    } else {
      final index = plants.indexWhere(
        (p) => p.id == widget.plant!.id,
      );

      if (index != -1) {
        plants[index].name = nameController.text.trim();
        plants[index].type = typeController.text.trim();
        plants[index].location = locationController.text.trim();
        plants[index].wateringInterval = wateringInterval;
      }
    }

    await PlantStorage.savePlants(plants);

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    nameController.dispose();
    typeController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.plant == null ? 'Add New Plant' : 'Edit Plant'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Center(
            child: Icon(
              Icons.local_florist,
              size: 75,
              color: Color(0xFF638568),
            ),
          ),
          const SizedBox(height: 25),
          _field('Plant Name', nameController, Icons.spa),
          const SizedBox(height: 18),
          _field('Plant Type', typeController, Icons.category_outlined),
          const SizedBox(height: 18),
          _field('Location', locationController, Icons.location_on_outlined),
          const SizedBox(height: 25),
          const Text(
            'Watering Interval',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<int>(
            value: wateringInterval,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: [1, 2, 3, 4, 5, 7, 10, 14].map((day) {
              return DropdownMenuItem(
                value: day,
                child: Text('Every $day day${day > 1 ? 's' : ''}'),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => wateringInterval = value);
              }
            },
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF638568),
              ),
              onPressed: savePlant,
              child: Text(
                widget.plant == null ? 'Save Plant' : 'Update Plant',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF638568)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}