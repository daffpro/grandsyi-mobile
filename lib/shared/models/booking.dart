class Booking {
  const Booking({
    required this.id,
    required this.courseTitle,
    required this.teacherName,
    required this.scheduledAt,
    required this.status,
    required this.totalAmount,
    required this.platformCommission,
    required this.teacherAmount,
  });

  final String id;
  final String courseTitle;
  final String teacherName;
  final DateTime scheduledAt;
  final String status;
  final int totalAmount;
  final int platformCommission;
  final int teacherAmount;
}

