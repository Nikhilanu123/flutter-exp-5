import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'course.dart';
import 'course_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    final wishlistCourses = courseProvider.wishlistCourses;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wishlist"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: wishlistCourses.isEmpty
          ? const Center(
              child: Text("No courses in wishlist yet."),
            )
          : ListView.builder(
              itemCount: wishlistCourses.length,
              itemBuilder: (context, index) {
                final course = wishlistCourses[index];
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
                      icon: const Icon(Icons.bookmark, color: Colors.blue),
                      onPressed: () {
                        courseProvider.toggleWishlist(course);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
