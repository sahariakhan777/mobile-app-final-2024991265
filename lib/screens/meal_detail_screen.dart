import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  Meal? meal;
  bool isLoading = true;
  bool isFavorite = false;
  bool isUpdatingFavorite = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await api.fetchMealDetails(widget.mealId);
      final favorite = await storage.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        meal = result;
        isFavorite = favorite;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to load recipe. Please try again.';
        isLoading = false;
      });
    }
  }

  Future<void> toggleFavorite() async {
    if (isUpdatingFavorite) return;

    setState(() {
      isUpdatingFavorite = true;
    });

    try {
      if (isFavorite) {
        await storage.removeFavorite(widget.mealId);
      } else {
        await storage.addFavorite(widget.mealId);
      }

      if (!mounted) return;

      setState(() {
        isFavorite = !isFavorite;
        isUpdatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite
                ? 'Recipe added to favorites!'
                : 'Recipe removed from favorites.',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isUpdatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not update favorite. Please try again.'),
        ),
      );
    }
  }

  Widget buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.deepOrange, size: 25),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: isUpdatingFavorite || isLoading || meal == null
                ? null
                : toggleFavorite,
            tooltip: 'Toggle favorite',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(errorMessage!),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: loadMeal,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : meal == null
          ? const Center(child: Text('Recipe not found.'))
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    meal!.image,
                    width: double.infinity,
                    height: 270,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 270,
                        width: double.infinity,
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.restaurant,
                          size: 80,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meal!.name,
                          style: const TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            Chip(
                              avatar: const Icon(
                                Icons.restaurant_menu,
                                size: 18,
                              ),
                              label: Text(meal!.category),
                            ),
                            Chip(
                              avatar: const Icon(Icons.public, size: 18),
                              label: Text(meal!.area),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        buildSectionTitle('Ingredients', Icons.shopping_basket),

                        const SizedBox(height: 15),

                        ...meal!.ingredients.map(
                          (ingredient) => Card(
                            elevation: 1,
                            margin: const EdgeInsets.only(bottom: 8),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: 21,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      ingredient,
                                      style: const TextStyle(fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        buildSectionTitle(
                          'Cooking Instructions',
                          Icons.menu_book,
                        ),

                        const SizedBox(height: 15),

                        ...meal!.instructions
                            .split(RegExp(r'\r?\n+'))
                            .where((step) => step.trim().isNotEmpty)
                            .toList()
                            .asMap()
                            .entries
                            .map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 15,
                                      backgroundColor: Colors.deepOrange,
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        entry.value.trim(),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          height: 1.6,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
