import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  List<Meal> favoriteMeals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final ids = await storage.getFavorites();

      final results = await Future.wait(
        ids.map((id) => api.fetchMealDetails(id)),
      );

      if (!mounted) return;

      setState(() {
        favoriteMeals = results.whereType<Meal>().toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to load favorites.';
        isLoading = false;
      });
    }
  }

  Future<void> removeFavorite(String mealId) async {
    await storage.removeFavorite(mealId);

    if (!mounted) return;

    setState(() {
      favoriteMeals.removeWhere((meal) => meal.id == mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage!),
                  ElevatedButton(
                    onPressed: loadFavorites,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : favoriteMeals.isEmpty
          ? const Center(child: Text('No favorite recipes yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favoriteMeals.length,

              itemBuilder: (context, index) {
                final meal = favoriteMeals[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),

                    leading: Image.network(
                      meal.image,
                      width: 75,
                      height: 75,
                      fit: BoxFit.cover,
                    ),

                    title: Text(
                      meal.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () {
                        removeFavorite(meal.id);
                      },
                    ),

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MealDetailScreen(mealId: meal.id),
                        ),
                      );

                      loadFavorites();
                    },
                  ),
                );
              },
            ),
    );
  }
}
