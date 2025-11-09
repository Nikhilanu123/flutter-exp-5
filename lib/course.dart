class Course {
  final String title;
  final String instructor;

  Course({required this.title, required this.instructor});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Course &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          instructor == other.instructor;

  @override
  int get hashCode => title.hashCode ^ instructor.hashCode;
}
