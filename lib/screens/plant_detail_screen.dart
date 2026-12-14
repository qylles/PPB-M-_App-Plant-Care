
import 'package:flutter/material.dart';
import '../models/plant.dart';

class PlantDetailScreen extends StatelessWidget {
  final Plant plant;

  const PlantDetailScreen({
    super.key,
    required this.plant,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.local_florist,
                size: 100,
                color: Color(0xFF638568),
              ),
            ),
            const SizedBox(height: 25),

            Center(
              child: Text(
                plant.name,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 25),

            _detailItem('Plant Type', plant.type),
            _detailItem('Location', plant.location),
            _detailItem(
              'Watering Interval',
              'Every ${plant.wateringInterval} days',
            ),
            _detailItem(
              'Last Watered',
              '${plant.lastWatered.day}/${plant.lastWatered.month}/${plant.lastWatered.year}',
            ),
            _detailItem(
              'Next Watering',
              '${plant.nextWatering.day}/${plant.nextWatering.month}/${plant.nextWatering.year}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value.isEmpty ? '-' : value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
