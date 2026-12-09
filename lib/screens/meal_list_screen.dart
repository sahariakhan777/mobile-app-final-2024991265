import 'package:flutter/material.dart';

import 'meal_detail_screen.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class MealListScreen extends StatefulWidget {
  final String categoryName;

  const MealListScreen({super.key, required this.categoryName});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi api = MealApi();

  List<Meal> meals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await api.fetchMealsByCategory(widget.categoryName);

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to load meals.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage!),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: loadMeals,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : meals.isEmpty
          ? const Center(child: Text('No meals found.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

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

                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MealDetailScreen(mealId: meal.id),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
