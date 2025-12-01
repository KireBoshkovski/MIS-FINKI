import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:helloworld/screens/home.dart';
import 'package:helloworld/services/firebase_service.dart';

import 'widgets/RandomMealLoader.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseService().initNotifications();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      navigatorKey: navigatorKey,
      home: const MyHomePage(title: 'Recipes'),
      routes: {
        '/random_meal': (context) => const RandomMealLoader(),
      },
    );
  }
}
