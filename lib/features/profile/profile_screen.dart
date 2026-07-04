import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Profil', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        const Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('AD')),
            title: Text('Amina Diop'),
            subtitle: Text('Étudiante Premium · Terminale'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.workspace_premium_outlined),
                title: Text('Premium Étudiant'),
                subtitle: Text('Enregistrements, assistant IA et réductions'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.smart_toy_outlined),
                title: Text('Assistant IA'),
                subtitle: Text('Résumés, quiz et fiches de révision'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

