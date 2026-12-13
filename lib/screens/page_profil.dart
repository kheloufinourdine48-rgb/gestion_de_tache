import 'package:flutter/material.dart';

import '../models/tache.dart';
import 'page_parametres.dart';
import 'page_statistiques.dart';

class PageProfil extends StatelessWidget {
  final List<Tache> taches;

  const PageProfil({super.key, this.taches = const []});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 56)),
            const SizedBox(height: 16),
            Text(
              'Noureddine',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              icon: const Icon(Icons.bar_chart),
              label: const Text('Mes statistiques'),
              onPressed: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PageStatistiques(taches: taches),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text('Paramètres'),
              onPressed: () async {
                final effacerToutesLesTaches = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PageParametres(),
                  ),
                );

                if (effacerToutesLesTaches == true && context.mounted) {
                  Navigator.pop(context, true);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
