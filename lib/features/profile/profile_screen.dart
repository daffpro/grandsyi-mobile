import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text('Profil', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: AppTheme.gold,
                  child: Text(
                    'AD',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Amina Diop',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Etudiante - Pack mensuel actif',
                        style: TextStyle(color: AppTheme.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: const [
              _ProfileTile(
                icon: Icons.workspace_premium_outlined,
                title: 'Abonnement',
                subtitle: 'Paiement mensuel, acces documents et videos',
              ),
              Divider(height: 1),
              _ProfileTile(
                icon: Icons.notifications_none,
                title: 'Notifications',
                subtitle: 'Rappels Zoom, paiements et nouveaux supports',
              ),
              Divider(height: 1),
              _ProfileTile(
                icon: Icons.folder_copy_outlined,
                title: 'Bibliotheque',
                subtitle: 'Documents, replays et exercices achetes',
              ),
              Divider(height: 1),
              _ProfileTile(
                icon: Icons.lock_outline,
                title: 'Confidentialite',
                subtitle: 'L etudiant ne voit pas les revenus mentor',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.navy),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
