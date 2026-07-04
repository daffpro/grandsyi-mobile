import 'package:flutter/material.dart';

import '../models/metric.dart';

class MetricTile extends StatelessWidget {
  const MetricTile({required this.metric, super.key});

  final Metric metric;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(metric.label, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text(metric.value, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(metric.detail, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

