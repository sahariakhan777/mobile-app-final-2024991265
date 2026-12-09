import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi api = MealApi();
  final TextEditingController controller = TextEditingController();

  List<Meal> results = [];
  bool isLoading = false;
  String? errorMessage;
  bool hasSearched = false;

  Future<void> searchMeals() async {
    final query = controller.text.trim();

    if (query.isEmpty) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
      hasSearched = true;
    });

    try {
      final meals = await api.searchMeals(query);

      if (!mounted) return;

      setState(() {
        results = meals;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to search recipes.';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Recipes')),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              onSubmitted: (_) => searchMeals(),
              decoration: InputDecoration(
                hintText: 'Search food...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controller.clear();

                    setState(() {
                      results = [];
                      hasSearched = false;
                      errorMessage = null;
                    });
                  },
                ),
              ),
            ),
          ),

          SizedBox(
            width: 160,
            child: ElevatedButton(
              onPressed: isLoading ? null : searchMeals,
              child: const Text('Search'),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          errorMessage!,
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 15),

                        ElevatedButton(
                          onPressed: searchMeals,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                : results.isEmpty
                ? Center(
                    child: Text(
                      hasSearched
                          ? 'No recipes found.'
                          : 'Search for your favorite food!',
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final meal = results[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        child: ListTile(
                          leading: Image.network(
                            meal.image,
                            width: 65,
                            height: 65,
                            fit: BoxFit.cover,
                          ),

                          title: Text(
                            meal.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                          ),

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
          ),
        ],
      ),
    );
  }
}
