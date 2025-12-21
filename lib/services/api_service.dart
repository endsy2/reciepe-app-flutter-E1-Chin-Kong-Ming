import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';
import '../models/category.dart';

class ApiService {
  static const String baseUrl = 'https://meal-db-sandy.vercel.app';
  static const String dbName = 'e1c090e2-1451-4d8a-be0d-460a54dfd71f';

  Map<String, String> get _headers => {'X-DB-NAME': dbName};

  Future<List<Meal>> getMeals() async {
    try {
      print('🔄 Fetching meals from: $baseUrl/meals');
      final response = await http.get(
        Uri.parse('$baseUrl/meals'),
        headers: _headers,
      );

      print('📡 Response status: ${response.statusCode}');
      print('📦 Response body length: ${response.body.length}');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        print('✅ Successfully loaded ${data.length} meals');
        return data.map((json) => Meal.fromJson(json)).toList();
      } else {
        print('❌ Failed with status: ${response.statusCode}');
        print('Response: ${response.body}');
        throw Exception('Failed to load meals: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error fetching meals: $e');
      rethrow;
    }
  }

  Future<List<Category>> getCategories() async {
    try {
      print('🔄 Fetching categories from: $baseUrl/categories');
      final response = await http.get(
        Uri.parse('$baseUrl/categories'),
        headers: _headers,
      );

      print('📡 Categories response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        print('✅ Successfully loaded ${data.length} categories');
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        print('❌ Failed with status: ${response.statusCode}');
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error fetching categories: $e');
      rethrow;
    }
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/meals?strCategory=$category'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load meals by category');
    }
  }

  Future<Meal> getMealById(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/meals/$id'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Meal.fromJson(data);
    } else {
      throw Exception('Failed to load meal details');
    }
  }

  Future<List<String>> getAreas() async {
    final meals = await getMeals();
    final areas = meals
        .where((meal) => meal.strArea != null && meal.strArea!.isNotEmpty)
        .map((meal) => meal.strArea!)
        .toSet()
        .toList();
    return areas;
  }
}
