import 'package:flutter/material.dart';

import '../screens/meal_details_screen.dart';
import '../services/service.dart';

class RandomMealLoader extends StatefulWidget {
  const RandomMealLoader({super.key});

  @override
  State<RandomMealLoader> createState() => _RandomMealLoaderState();
}

class _RandomMealLoaderState extends State<RandomMealLoader> {
  @override
  void initState() {
    super.initState();
    _loadAndNavigate();
  }

  void _loadAndNavigate() async {
    try {
      final randomMeal = await Service().loadRandomMeal();
      if (!mounted) return;
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  MealDetailsScreen(mealId: randomMeal.idMeal)));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to load random meal")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
