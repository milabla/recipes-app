import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal_detail.dart';
import '../models/meal_summary.dart';

class MealService {
  static const String _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$_base/$path'));
    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode}');
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final list = (data['categories'] ?? []) as List;
    return list.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php?c=$category');
    final list = (data['meals'] ?? []) as List;
    return list.map((e) => MealSummary.fromJson(e)).toList();
  }

  Future<List<MealSummary>> searchMealsInCategory(
      String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeComponent(query)}');
    final list = (data['meals'] ?? []) as List;
    return list
        .where((e) => e['strCategory'] == category)
        .map((e) => MealSummary.fromJson(e))
        .toList();
  }

  Future<MealDetail> fetchMealDetail(String id) async {
    final data = await _get('lookup.php?i=$id');
    final list = (data['meals'] ?? []) as List;
    if (list.isEmpty) throw Exception('Recipe not found');
    return MealDetail.fromJson(list.first);
  }

  Future<MealDetail> fetchRandomMeal() async {
    final data = await _get('random.php');
    final list = (data['meals'] ?? []) as List;
    if (list.isEmpty) throw Exception('No recipe');
    return MealDetail.fromJson(list.first);
  }
}