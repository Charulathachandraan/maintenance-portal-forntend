import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000';

  // ---------- LOGIN ----------
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to login: ${res.body}');
    }
    return jsonDecode(res.body);
  }

  // ---------- PLANT LIST ----------
  static Future<List<Map<String, dynamic>>> getPlantList(String mainEngineer) async {
    final res = await http.post(
      Uri.parse('$baseUrl/plantlist'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'mainEngineer': mainEngineer}),
    );
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    final data = jsonDecode(res.body);
    if (data['success'] != true) {
      throw Exception('Failed to fetch plants');
    }
    return List<Map<String, dynamic>>.from(data['plants'] ?? []);
  }

  // ---------- PLANT DETAILS ----------
  static Future<List<Map<String, dynamic>>> getPlantDetails(String werks) async {
    final res = await http.post(
      Uri.parse('$baseUrl/plantdetails'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'werks': werks}),
    );
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    final data = jsonDecode(res.body);
    if (data['success'] != true) {
      throw Exception('Failed to fetch plant details');
    }
    return List<Map<String, dynamic>>.from(data['details'] ?? []);
  }

  // ---------- NOTIFICATIONS ----------
  static Future<List<Map<String, dynamic>>> getNotifications(String plant) async {
    final res = await http.post(
      Uri.parse('$baseUrl/notifications'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'plant': plant}),
    );
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    final data = jsonDecode(res.body);
    if (data['success'] != true) {
      throw Exception('Failed to fetch notifications');
    }
    return List<Map<String, dynamic>>.from(data['notifications'] ?? []);
  }

  // ---------- WORK ORDERS ----------
  static Future<List<Map<String, dynamic>>> getWorkOrders(String plant) async {
    final res = await http.post(
      Uri.parse('$baseUrl/workorder'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'plant': plant}),
    );
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    final data = jsonDecode(res.body);
    if (data['success'] != true) {
      throw Exception('Failed to fetch work orders');
    }
    return List<Map<String, dynamic>>.from(data['workOrders'] ?? []);
  }
}
