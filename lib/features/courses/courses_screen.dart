import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../shared/widgets/course_card.dart';

class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider);

    return courses.when(
      data: (items) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Cours disponibles', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          ...items.map((course) => CourseCard(course: course)),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Erreur: $error')),
    );
  }
}

