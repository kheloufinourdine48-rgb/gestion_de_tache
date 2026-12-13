import 'package:flutter/material.dart';

import '../models/tache.dart';
import 'page_ajouter_tache.dart';
import 'page_details_tache.dart';

class PageListeTaches extends StatefulWidget {
  const PageListeTaches({super.key});

  @override
  State<PageListeTaches> createState() => _PageListeTachesState();
}

class _PageListeTachesState extends State<PageListeTaches> {
  final List<Tache> taches = [
    Tache(
      titre: 'Faire les cours',
      description: 'Informatique',
      date: DateTime(2026, 10, 26),
      priorite: 'Haute',
      estTerminee: false,
    ),
    Tache(
      titre: 'Appeler la famille',
      description: '',
      date: DateTime(2026, 10, 26),
      priorite: 'Moyenne',
      estTerminee: true,
    ),
    Tache(
      titre: 'Aller au gym',
      description: '',
      date: DateTime(2026, 10, 26),
      priorite: 'Basse',
      estTerminee: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Liste')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouvelleTache = await Navigator.push<Tache>(
            context,
            MaterialPageRoute(builder: (context) => const PageAjouterTache()),
          );

          if (nouvelleTache != null && mounted) {
            setState(() {
              taches.add(nouvelleTache);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: taches.length,
        itemBuilder: (context, index) {
          final tache = taches[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(tache.titre),
              subtitle: Text(
                '${tache.date.day}/${tache.date.month}/${tache.date.year}',
              ),
              trailing: Text(tache.priorite),
              onTap: () async {
                final resultat = await Navigator.push<Object>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PageDetailsTache(tache: tache),
                  ),
                );

                if (!mounted) return;

                // Le détail renvoie true après confirmation de la suppression.
                if (resultat == true) {
                  setState(() {
                    taches.removeAt(index);
                  });
                } else if (resultat is Tache) {
                  setState(() {
                    taches[index] = resultat;
                  });
                }
              },
            ),
          );
        },
      ),
    );
  }
}
