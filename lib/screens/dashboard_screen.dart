import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final String userId;
  const DashboardScreen({Key? key, required this.userId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Center(
        child: Text("Welcome $userId", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
