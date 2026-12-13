import 'package:flutter/material.dart';

import '../models/tache.dart';

class PageStatistiques extends StatelessWidget {
  final List<Tache> taches;

  const PageStatistiques({super.key, required this.taches});

  @override
  Widget build(BuildContext context) {
    final total = taches.length;
    final terminees = taches.where((tache) => tache.estTerminee).length;
    final aFaire = total - terminees;

    final hautes = taches.where((tache) => tache.priorite == 'Haute').length;
    final moyennes = taches
        .where((tache) => tache.priorite == 'Moyenne')
        .length;
    final basses = taches.where((tache) => tache.priorite == 'Basse').length;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Total des tâches'),
            trailing: Text('$total'),
          ),
          ListTile(title: const Text('À faire'), trailing: Text('$aFaire')),
          ListTile(
            title: const Text('Terminées'),
            trailing: Text('$terminees'),
          ),
          const Divider(),
          Text('Par priorité', style: Theme.of(context).textTheme.titleLarge),
          ListTile(title: const Text('Haute'), trailing: Text('$hautes')),
          ListTile(title: const Text('Moyenne'), trailing: Text('$moyennes')),
          ListTile(title: const Text('Basse'), trailing: Text('$basses')),
        ],
      ),
    );
  }
}
