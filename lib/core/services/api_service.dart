import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/property.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api';

  Future<bool> testConnection() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/test'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error testing connection: $e');
      return false;
    }
  }

  Future<List<Property>> getProperties() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/properties'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] && data['data'] != null) {
          return (data['data'] as List)
              .map((json) => Property.fromJson(json))
              .toList();
        }
      }
      return [];
    } catch (e) {
      print('Error getting properties: $e');
      return [];
    }
  }

  Future<bool> addProperty(Property property) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/properties'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(property.toJson()),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error adding property: $e');
      return false;
    }
  }

  // Future<List<Feature>> getFeatures() async {
  //   try {
  //     final response = await http.get(Uri.parse('$baseUrl/features'));
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       if (data['success'] && data['data'] != null) {
  //         return (data['data'] as List)
  //             .map((json) => Feature.fromJson(json))
  //             .toList();
  //       }
  //     }
  //     return [];
  //   } catch (e) {
  //     print('Error getting features: $e');
  //     return [];
  //   }
  // }
}