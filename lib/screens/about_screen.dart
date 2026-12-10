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
                backgroundImage: const AssetImage('assets/images/sojoy.jpg'),
              ),

              const SizedBox(height: 24),

              // App Name
              const Text(
                'Okay Restaurant',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // Developer Name
              const Text(
                'Developer: SOJOY GOLAM MOSTAFA',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Student ID
              const Text(
                'Student ID: 2024591214',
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
                'Okay Restaurant is a Flutter application '
                'designed to help users explore delicious meals, '
                'discover food options, search for dishes, '
                'and find detailed information about recipes. '
                'It provides a simple and user-friendly '
                'experience for food lovers.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 20),

              const Divider(),

              // App Features
              const Text(
                'App Features',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              const ListTile(
                leading: Icon(Icons.restaurant_menu),
                title: Text('Explore delicious meals'),
              ),

              const ListTile(
                leading: Icon(Icons.search),
                title: Text('Search food and recipes'),
              ),

              const ListTile(
                leading: Icon(Icons.menu_book),
                title: Text('View meal details'),
              ),

              const ListTile(
                leading: Icon(Icons.favorite),
                title: Text('Save favorite meals'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
