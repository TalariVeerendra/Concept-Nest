import 'dart:convert';
import 'package:flutter/services.dart';

class DataService {
  /// Load the entire JSON file as a Map
  static Future<Map<String, dynamic>> loadJson() async {
    try {
      final String response = await rootBundle.loadString('assets/data/file.json');
      final data = jsonDecode(response);
      return Map<String, dynamic>.from(data);
    } catch (e) {
      // Return empty map on error
      print("Error loading JSON: $e");
      return {};
    }
  }

  /// Get Recommended items
  static Future<List<Map<String, dynamic>>> getRecommended() async {
    final data = await loadJson();
    final List rawList = data["recommended"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Subjects
  static Future<List<Map<String, dynamic>>> getSubjects() async {
    final data = await loadJson();
    final List rawList = data["subjects"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Explanations
  static Future<List<Map<String, dynamic>>> getExplanations() async {
    final data = await loadJson();
    final List rawList = data["explanations"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Subtopics
  static Future<List<Map<String, dynamic>>> getSubTopics() async {
    final data = await loadJson();
    final List rawList = data["subtopics"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }
}
