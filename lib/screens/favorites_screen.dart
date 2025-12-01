import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../widgets/meal_grid.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> favoriteMeals;

  const FavoritesScreen({super.key, required this.favoriteMeals});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text('Your Favorites'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary),
        body: favoriteMeals.isEmpty
            ? const Center(child: Text("No favorites yet!"))
            : SingleChildScrollView(
                child: Column(children: [
                const SizedBox(height: 12),
                MealGrid(meals: favoriteMeals)
              ])));
  }
}
