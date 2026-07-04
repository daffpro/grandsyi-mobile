import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../shared/widgets/metric_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(metricsProvider);
    final products = ref.watch(productsProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Tableau de bord', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        metrics.when(
          data: (items) => Column(
            children: items.map((metric) => MetricTile(metric: metric)).toList(),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Text('Erreur: $error'),
        ),
        const SizedBox(height: 16),
        Text('Marketplace', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        products.when(
          data: (items) => Column(
            children: items
                .map(
                  (product) => Card(
                    child: ListTile(
                      title: Text(product.title),
                      subtitle: Text('${product.type} · ${product.teacherName}'),
                      trailing: Text('${product.price} XOF'),
                    ),
                  ),
                )
                .toList(),
          ),
          loading: () => const LinearProgressIndicator(),
          error: (error, stackTrace) => Text('Erreur: $error'),
        ),
      ],
    );
  }
}

