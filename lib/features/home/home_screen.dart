import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/metric_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(metricsProvider);
    final products = ref.watch(productsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const _LearningHeader(),
        const SizedBox(height: 16),
        const _ShortcutGrid(),
        const SizedBox(height: 18),
        _SectionTitle(
          title: 'Tableau de bord',
          actionLabel: 'Voir tout',
          onPressed: () {},
        ),
        const SizedBox(height: 10),
        metrics.when(
          data: (items) => Column(
            children: [
              for (final metric in items) ...[
                MetricTile(metric: metric),
                const SizedBox(height: 10),
              ],
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Text('Erreur: $error'),
        ),
        const SizedBox(height: 8),
        _SectionTitle(
          title: 'Bibliotheque',
          actionLabel: 'Marketplace',
          onPressed: () {},
        ),
        const SizedBox(height: 10),
        products.when(
          data: (items) => Column(
            children: [
              for (final product in items) ...[
                Card(
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppTheme.goldSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        product.type == 'Video'
                            ? Icons.play_circle_outline
                            : Icons.description_outlined,
                        color: AppTheme.navy,
                      ),
                    ),
                    title: Text(product.title),
                    subtitle: Text('${product.type} - ${product.teacherName}'),
                    trailing: Text(
                      product.price == 0 ? 'Inclus' : '${product.price} XOF',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
          loading: () => const LinearProgressIndicator(),
          error: (error, stackTrace) => Text('Erreur: $error'),
        ),
      ],
    );
  }
}

class _LearningHeader extends StatelessWidget {
  const _LearningHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.navy,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white,
                  child: Text(
                    'AD',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bonjour Amina',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'Pack mensuel actif',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Alertes',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none,
                    color: AppTheme.gold,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                _ProgressSegment(active: true),
                _ProgressSegment(active: false),
                _ProgressSegment(active: false),
                _ProgressSegment(active: false),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            margin: const EdgeInsets.fromLTRB(14, 0, 14, 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.gold,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 34,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.school_outlined, color: AppTheme.navy),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mathematiques Terminale',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: AppTheme.navy),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Mamadou Ndiaye - Zoom a 14:00',
                        style: TextStyle(
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.navy,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {},
                  child: const Text('Ouvrir'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressSegment extends StatelessWidget {
  const _ProgressSegment({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 7,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: active ? AppTheme.gold : Colors.white24,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid();

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.menu_book_outlined, 'Cours'),
      (Icons.videocam_outlined, 'Videos'),
      (Icons.calendar_month_outlined, 'Planning'),
      (Icons.chat_bubble_outline, 'Messages'),
    ];

    return Row(
      children: [
        for (final item in items) ...[
          Expanded(
            child: Container(
              height: 82,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppTheme.line),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.$1, color: AppTheme.navy),
                  const SizedBox(height: 8),
                  Text(
                    item.$2,
                    style: const TextStyle(
                      color: AppTheme.navy,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (item != items.last) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(onPressed: onPressed, child: Text(actionLabel)),
      ],
    );
  }
}
