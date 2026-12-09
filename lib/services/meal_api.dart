import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. Get all food categories
  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List categories = data['categories'] ?? [];

    return categories.map((json) => Category.fromJson(json)).toList();
  }

  // 2. Get meals by category
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }

  // 3. Get full meal details
  Future<Meal?> fetchMealDetails(String id) async {
    final uri = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': id});

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);
    final List? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      return null;
    }

    return Meal.fromJson(meals[0]);
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': query});

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);
    final List meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }
}
