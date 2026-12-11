import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Developer Profile Photo
              CircleAvatar(
                radius: 75,
                backgroundImage: const AssetImage('assets/images/profile.jpg'),
              ),

              const SizedBox(height: 24),

              // App Name
              const Text(
                "Saharia's Kitchen",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // Developer Name
              const Text(
                'Developer: Khan Md Saharia',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Student ID
              const Text(
                'Student ID: 2024991265',
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              // University
              const Text(
                'Kyungsung University',
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 24),

              // Application Description
              const Text(
                "Saharia's Kitchen is a Flutter application "
                "that helps users discover recipes, search "
                "for meals, and save their favorite recipes. "
                "Recipe information is provided by TheMealDB API.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 20),

              // App Features
              const Divider(),

              const Text(
                'App Features',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              const ListTile(
                leading: Icon(Icons.restaurant_menu),
                title: Text('Browse meal categories'),
              ),

              const ListTile(
                leading: Icon(Icons.search),
                title: Text('Search recipes'),
              ),

              const ListTile(
                leading: Icon(Icons.menu_book),
                title: Text('View recipe details'),
              ),

              const ListTile(
                leading: Icon(Icons.favorite),
                title: Text('Save favorite recipes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
