import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Saharia\'s Kitchen'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),

            CircleAvatar(
              radius: 65,
              backgroundColor: Colors.deepOrange.shade100,
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
            ),

            const SizedBox(height: 18),

            const Text(
              "Saharia's Kitchen",
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Discover delicious recipes and cooking ideas',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    Text(
                      'Developer Information',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(height: 25),
                    ListTile(
                      leading: Icon(Icons.person, color: Colors.deepOrange),
                      title: Text('Developer'),
                      subtitle: Text('Khan Md Saharia'),
                    ),
                    ListTile(
                      leading: Icon(Icons.badge, color: Colors.deepOrange),
                      title: Text('Student ID'),
                      subtitle: Text('2024991265'),
                    ),
                    ListTile(
                      leading: Icon(Icons.school, color: Colors.deepOrange),
                      title: Text('University'),
                      subtitle: Text('Kyungsung University'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'About the Application',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Saharia's Kitchen is a Flutter recipe application "
                      "that helps users discover meals, search recipes, "
                      "view cooking instructions, and save their "
                      "favorite recipes. Recipe information is provided "
                      "by TheMealDB API.",
                      style: TextStyle(fontSize: 15, height: 1.6),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'App Features',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    ListTile(
                      leading: Icon(
                        Icons.restaurant_menu,
                        color: Colors.deepOrange,
                      ),
                      title: Text('Browse meal categories'),
                    ),
                    ListTile(
                      leading: Icon(Icons.search, color: Colors.deepOrange),
                      title: Text('Search recipes'),
                    ),
                    ListTile(
                      leading: Icon(Icons.menu_book, color: Colors.deepOrange),
                      title: Text('View recipe details'),
                    ),
                    ListTile(
                      leading: Icon(Icons.favorite, color: Colors.deepOrange),
                      title: Text('Save favorite recipes'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Developed by Khan Md Saharia",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
