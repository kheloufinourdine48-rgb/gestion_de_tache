import 'package:flutter/material.dart';

import '../models/tache.dart';
import 'page_ajouter_tache.dart';

class PageDetailsTache extends StatelessWidget {
  final Tache tache;

  const PageDetailsTache({super.key, required this.tache});

  @override
  Widget build(BuildContext context) {
    final date = '${tache.date.day}/${tache.date.month}/${tache.date.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Détail de la tâche')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tache.titre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text('Date : $date'),
            Text('Priorité : ${tache.priorite}'),
            Text(tache.estTerminee ? 'Statut : Terminée' : 'Statut : À faire'),
            const SizedBox(height: 10),
            if (tache.description.isNotEmpty) Text(tache.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final tacheModifiee = await Navigator.push<Tache>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PageAjouterTache(tache: tache),
                  ),
                );

                if (tacheModifiee != null && context.mounted) {
                  Navigator.pop(context, tacheModifiee);
                }
              },
              child: const Text('Modifier'),
            ),
          ],
        ),
      ),
    );
  }
}
