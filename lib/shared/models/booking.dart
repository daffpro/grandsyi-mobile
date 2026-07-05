class Booking {
  const Booking({
    required this.id,
    required this.courseTitle,
    required this.teacherName,
    required this.scheduledAt,
    required this.status,
    required this.paymentStatus,
    required this.deliveryMode,
    required this.accessLabel,
    required this.totalAmount,
  });

  final String id;
  final String courseTitle;
  final String teacherName;
  final DateTime scheduledAt;
  final String status;
  final String paymentStatus;
  final String deliveryMode;
  final String accessLabel;
  final int totalAmount;
}
