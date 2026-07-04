class Course {
  const Course({
    required this.id,
    required this.title,
    required this.subject,
    required this.teacherName,
    required this.level,
    required this.format,
    required this.price,
    required this.ratingAverage,
  });

  final String id;
  final String title;
  final String subject;
  final String teacherName;
  final String level;
  final String format;
  final int price;
  final double ratingAverage;
}

