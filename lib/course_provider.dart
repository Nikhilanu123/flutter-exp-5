import 'package:flutter/material.dart';
import 'course.dart';

class CourseProvider with ChangeNotifier {
  final List<Course> _favoriteCourses = [];
  final List<Course> _wishlistCourses = [];

  List<Course> get favoriteCourses => _favoriteCourses;
  List<Course> get wishlistCourses => _wishlistCourses;

  void toggleFavorite(Course course) {
    if (_favoriteCourses.contains(course)) {
      _favoriteCourses.remove(course);
    } else {
      _favoriteCourses.add(course);
    }
    notifyListeners();
  }

  void toggleWishlist(Course course) {
    if (_wishlistCourses.contains(course)) {
      _wishlistCourses.remove(course);
    } else {
      _wishlistCourses.add(course);
    }
    notifyListeners();
  }
}
