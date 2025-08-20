// import 'package:flutter/material.dart';

// class PlantDetailScreen extends StatelessWidget {
//   final String plantId;
//   const PlantDetailScreen({super.key, required this.plantId});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Plant $plantId Details')),
//       body: const Center(
//         child: Text('Notifications & Work Orders will appear here.'),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PlantDetailScreen extends StatefulWidget {
  final String plantId;
  const PlantDetailScreen({super.key, required this.plantId});

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Plant ${widget.plantId}"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Details"),
            Tab(text: "Notifications"),
            Tab(text: "Work Orders"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPlantDetails(),
          _buildNotifications(),
          _buildWorkOrders(),
        ],
      ),
    );
  }

  Widget _buildPlantDetails() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: ApiService.getPlantDetails(widget.plantId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
        final details = snapshot.data ?? [];
        if (details.isEmpty) return const Center(child: Text("No details found"));

        return ListView.builder(
          itemCount: details.length,
          itemBuilder: (context, i) {
            final d = details[i];
            return Card(
              child: ListTile(
                title: Text(d["name"] ?? "Unknown"),
                subtitle: Text("City: ${d["city"] ?? ''}\nAddress: ${d["address"] ?? ''}"),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildNotifications() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: ApiService.getNotifications(widget.plantId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
        final notifs = snapshot.data ?? [];
        if (notifs.isEmpty) return const Center(child: Text("No notifications"));

        return ListView.builder(
          itemCount: notifs.length,
          itemBuilder: (context, i) {
            final n = notifs[i];
            return Card(
              child: ListTile(
                title: Text(n["description"] ?? ""),
                subtitle: Text("Type: ${n["notificationType"]}, Priority: ${n["priority"] ?? 'N/A'}"),
                trailing: Text(n["notificationNumber"] ?? ""),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildWorkOrders() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: ApiService.getWorkOrders(widget.plantId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
        final orders = snapshot.data ?? [];
        if (orders.isEmpty) return const Center(child: Text("No work orders"));

        return ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, i) {
            final o = orders[i];
            return Card(
              child: ListTile(
                title: Text(o["name"] ?? ""),
                subtitle: Text("Type: ${o["documentType"]}, Order#: ${o["orderNumber"]}"),
              ),
            );
          },
        );
      },
    );
  }
}
