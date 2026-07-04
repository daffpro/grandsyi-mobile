import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/course.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({required this.course, super.key});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final price = NumberFormat.currency(locale: 'fr_SN', name: 'XOF', decimalDigits: 0).format(course.price);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(label: Text(course.subject)),
            const SizedBox(height: 10),
            Text(course.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text('${course.teacherName} · ${course.level} · ${course.format}'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$price · ${course.ratingAverage}/5'),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Réserver'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

