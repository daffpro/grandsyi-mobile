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
      const Metric(label: 'Sessions', value: '372', detail: '+18 %'),
      const Metric(label: 'Commission', value: '421 500 XOF', detail: '10 %'),
      const Metric(label: 'Professeurs', value: '214', detail: 'vérifiés'),
    ];
  }

  Future<List<Course>> fetchCourses() async {
    return [
      const Course(
        id: 'course-1',
        title: 'Mathématiques Terminale',
        subject: 'Mathématiques',
        teacherName: 'Mamadou Ndiaye',
        level: 'Terminale',
        format: 'En ligne',
        price: 10000,
        ratingAverage: 4.8,
      ),
      const Course(
        id: 'course-2',
        title: 'Conversation anglaise',
        subject: 'Anglais',
        teacherName: 'Sokhna Ba',
        level: 'Intermédiaire',
        format: 'Hybride',
        price: 8500,
        ratingAverage: 4.7,
      ),
    ];
  }

  Future<List<Booking>> fetchBookings() async {
    return [
      Booking(
        id: 'booking-1',
        courseTitle: 'Mathématiques Terminale',
        teacherName: 'Mamadou Ndiaye',
        scheduledAt: DateTime(2026, 6, 25, 14),
        status: 'confirmed',
        totalAmount: 10000,
        platformCommission: 1000,
        teacherAmount: 9000,
      ),
    ];
  }

  Future<List<Product>> fetchProducts() async {
    return [
      const Product(
        id: 'product-1',
        title: 'Fiches de révision Bac Maths',
        type: 'Pack exercices',
        teacherName: 'Mamadou Ndiaye',
        price: 4500,
      ),
    ];
  }
}

