import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/network/api_client.dart';

class BookingsScreen extends ConsumerWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(bookingsProvider);
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    return bookings.when(
      data: (items) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Réservations', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          ...items.map(
            (booking) => Card(
              child: ListTile(
                title: Text(booking.courseTitle),
                subtitle: Text('${booking.teacherName} · ${dateFormat.format(booking.scheduledAt)}'),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(booking.status),
                    Text('${booking.teacherAmount} XOF prof'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Erreur: $error')),
    );
  }
}

