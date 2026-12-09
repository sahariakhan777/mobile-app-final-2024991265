import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  static const String key = 'favorite_meals';

  // Get all favorite meal IDs
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(key) ?? [];
  }

  // Add a meal to favorites
  Future<void> addFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();

    final favorites = prefs.getStringList(key) ?? [];

    if (!favorites.contains(mealId)) {
      favorites.add(mealId);
      await prefs.setStringList(key, favorites);
    }
  }

  // Remove a meal from favorites
  Future<void> removeFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();

    final favorites = prefs.getStringList(key) ?? [];

    favorites.remove(mealId);

    await prefs.setStringList(key, favorites);
  }

  // Check if a meal is already favorite
  Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();

    return favorites.contains(mealId);
  }
}
