import 'package:flutter/material.dart';

import 'screens/main_screen.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // App Name
      title: "Saharia's Kitchen",

      // Custom Food Theme
      theme: ThemeData(
        useMaterial3: true,

        // Main Color Theme
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85C38),
          brightness: Brightness.light,
          surface: const Color(0xFFFFFBF5),
        ),

        // Background Color
        scaffoldBackgroundColor: const Color(0xFFFFFBF5),

        // App Bar Theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFFBF5),
          foregroundColor: Color(0xFF3E2723),
          elevation: 0,
          centerTitle: false,
        ),

        // Card Theme
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        // Elevated Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB85C38),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // Bottom Navigation Bar Theme
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFFB85C38),
          unselectedItemColor: Color(0xFF795548),
          elevation: 8,
        ),
      ),

      home: const MainScreen(),
    );
  }
}
