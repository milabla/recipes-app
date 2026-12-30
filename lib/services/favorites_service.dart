import 'package:flutter/foundation.dart';
import '../models/meal_summary.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  final List<MealSummary> _items = [];

  List<MealSummary> get items => List.unmodifiable(_items);

  bool isFavorite(String id) => _items.any((m) => m.id == id);

  void toggle(MealSummary meal) {
    if (isFavorite(meal.id)) {
      _items.removeWhere((m) => m.id == meal.id);
    } else {
      _items.add(meal);
    }
    notifyListeners();
  }
}