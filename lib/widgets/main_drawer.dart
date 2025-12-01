import 'package:flutter/material.dart';
import 'package:helloworld/services/favorite_service.dart';

import '../models/meal.dart';
import '../models/meal_details.dart';
import '../screens/favorites_screen.dart';
import '../services/service.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  void _goToFavorites(BuildContext context) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    // 2. Close the drawer immediately
    navigator.pop();

    // 3. Show the loading dialog
    // We can't await this because we need to manually pop it later
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final favoriteService = FavoriteService();
      final service = Service();

      final favoriteIds = await favoriteService.getFavoriteIds();

      final futures =
          favoriteIds.map((id) => service.loadMealDetailsById(id)).toList();

      final detailsList = await Future.wait(futures);

      final validMeals = detailsList
          .whereType<MealDetails>()
          .map((detail) => Meal(
              id: detail.idMeal, name: detail.name, imageUrl: detail.thumbnail))
          .toList();

      // 4. Use the captured 'navigator' instead of 'context'
      // This pops the Loading Dialog
      navigator.pop();

      // 5. Navigate to the screen
      navigator.push(
        MaterialPageRoute(
          builder: (context) => FavoritesScreen(favoriteMeals: validMeals),
        ),
      );
    } catch (e) {
      // Handle error using captured references
      navigator.pop(); // Close loading dialog
      messenger.showSnackBar(
        SnackBar(content: Text('Error loading favorites: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
        child: SafeArea(
            child: Column(children: [
      ListTile(
          leading: const Icon(Icons.favorite),
          title: const Text('Favorites'),
          onTap: () => _goToFavorites(context))
    ])));
  }
}
