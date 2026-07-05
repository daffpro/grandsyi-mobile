import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/models/booking.dart';
import '../../shared/models/course.dart';
import '../../shared/models/metric.dart';
import '../../shared/models/product.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final metricsProvider = FutureProvider<List<Metric>>((ref) {
  return ref.watch(apiClientProvider).fetchMetrics();
});

final coursesProvider = FutureProvider<List<Course>>((ref) {
  return ref.watch(apiClientProvider).fetchCourses();
});

final bookingsProvider = FutureProvider<List<Booking>>((ref) {
  return ref.watch(apiClientProvider).fetchBookings();
});

final productsProvider = FutureProvider<List<Product>>((ref) {
  return ref.watch(apiClientProvider).fetchProducts();
});

class ApiClient {
  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'http://localhost:3000/api/v1',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  final Dio _dio;

  Dio get dio => _dio;

  Future<List<Metric>> fetchMetrics() async {
    return [
      const Metric(label: 'Cours actifs', value: '3', detail: '2 en ligne'),
      const Metric(label: 'Progression', value: '68 %', detail: 'Pack mensuel'),
      const Metric(label: 'Supports', value: '12', detail: 'Docs et videos'),
    ];
  }

  Future<List<Course>> fetchCourses() async {
    return [
      const Course(
        id: 'course-1',
        title: 'Mathematiques Terminale',
        subject: 'Mathematiques',
        teacherName: 'Mamadou Ndiaye',
        level: 'Terminale',
        format: 'En ligne',
        sessionType: 'Individuel',
        durationMinutes: 60,
        capacity: 1,
        price: 10000,
        ratingAverage: 4.8,
      ),
      const Course(
        id: 'course-2',
        title: 'Conversation anglaise',
        subject: 'Anglais',
        teacherName: 'Sokhna Ba',
        level: 'Intermediaire',
        format: 'Hybride',
        sessionType: 'Groupe',
        durationMinutes: 90,
        capacity: 8,
        price: 8500,
        ratingAverage: 4.7,
      ),
    ];
  }

  Future<List<Booking>> fetchBookings() async {
    return [
      Booking(
        id: 'booking-1',
        courseTitle: 'Mathematiques Terminale',
        teacherName: 'Mamadou Ndiaye',
        scheduledAt: DateTime(2026, 7, 25, 14),
        status: 'Confirme',
        paymentStatus: 'Paiement valide',
        deliveryMode: 'En ligne',
        accessLabel: 'Salle Zoom prete',
        totalAmount: 10000,
      ),
      Booking(
        id: 'booking-2',
        courseTitle: 'Conversation anglaise',
        teacherName: 'Sokhna Ba',
        scheduledAt: DateTime(2026, 7, 27, 18),
        status: 'En attente',
        paymentStatus: 'Paiement mensuel a finaliser',
        deliveryMode: 'Hybride',
        accessLabel: 'Lieu et lien apres confirmation',
        totalAmount: 25000,
      ),
    ];
  }

  Future<List<Product>> fetchProducts() async {
    return [
      const Product(
        id: 'product-1',
        title: 'Fiches de revision Bac Maths',
        type: 'Document',
        teacherName: 'Mamadou Ndiaye',
        price: 4500,
      ),
      const Product(
        id: 'product-2',
        title: 'Replay: methodes de dissertation',
        type: 'Video',
        teacherName: 'Sokhna Ba',
        price: 0,
      ),
    ];
  }
}
