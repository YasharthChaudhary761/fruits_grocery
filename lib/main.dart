import 'package:e_grocery_store/Screens/splash/auth/login_screen.dart';
import 'package:e_grocery_store/Screens/splash/home/home_screen.dart';
import 'package:e_grocery_store/Screens/splash/splash_screen.dart';
import 'package:e_grocery_store/models/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cart(),
      builder: (context, child) =>
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
