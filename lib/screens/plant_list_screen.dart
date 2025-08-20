import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'plant_detail_screen.dart';

class PlantListScreen extends StatefulWidget {
  final String engineerId;
  const PlantListScreen({super.key, required this.engineerId});

  @override
  State<PlantListScreen> createState() => _PlantListScreenState();
}

class _PlantListScreenState extends State<PlantListScreen> {
  late Future<List<Map<String, dynamic>>> _plants;

  @override
  void initState() {
    super.initState();
    _plants = ApiService.getPlantList(widget.engineerId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plant List')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _plants,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final plants = snapshot.data ?? [];
          if (plants.isEmpty) {
            return const Center(child: Text('No plants found'));
          }

          return ListView.builder(
            itemCount: plants.length,
            itemBuilder: (context, i) {
              final p = plants[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.factory),
                  title: Text('Plant: ${p['werks']}'),
                  subtitle: Text('Engineer: ${p['mainEngineer']}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlantDetailScreen(plantId: p['werks']),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
