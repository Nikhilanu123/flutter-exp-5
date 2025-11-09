import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'course.dart';
import 'course_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    final favoriteCourses = courseProvider.favoriteCourses;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: favoriteCourses.isEmpty
          ? const Center(
              child: Text("No favorite courses yet."),
            )
          : ListView.builder(
              itemCount: favoriteCourses.length,
              itemBuilder: (context, index) {
                final course = favoriteCourses[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  child: ListTile(
                    title: Text(course.title,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    subtitle: Text("Instructor: ${course.instructor}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () {
                        courseProvider.toggleFavorite(course);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
