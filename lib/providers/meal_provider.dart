import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/meal.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../database/database_helper.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final mealsProvider = FutureProvider<List<Meal>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getMeals();
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getCategories();
});

final areasProvider = FutureProvider<List<String>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getAreas();
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final filteredMealsProvider = FutureProvider<List<Meal>>((ref) async {
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final apiService = ref.watch(apiServiceProvider);

  if (selectedCategory == null) {
    return await apiService.getMeals();
  } else {
    return await apiService.getMealsByCategory(selectedCategory);
  }
});

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<Meal>>(
  (ref) => FavoritesNotifier(),
);

class FavoritesNotifier extends StateNotifier<List<Meal>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await DatabaseHelper.instance.getFavorites();
    state = favorites;
  }

  Future<void> toggleFavorite(Meal meal) async {
    final isFav = await DatabaseHelper.instance.isFavorite(meal.idMeal);

    if (isFav) {
      await DatabaseHelper.instance.deleteFavorite(meal.idMeal);
      state = state.where((m) => m.idMeal != meal.idMeal).toList();
    } else {
      await DatabaseHelper.instance.insertFavorite(meal);
      state = [...state, meal];
    }
  }

  Future<bool> isFavorite(String idMeal) async {
    return await DatabaseHelper.instance.isFavorite(idMeal);
  }
}
