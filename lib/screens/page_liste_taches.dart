import 'package:flutter/material.dart';

import '../models/tache.dart';
import '../widgets/carte_tache.dart';
import 'page_ajouter_tache.dart';
import 'page_calendrier.dart';
import 'page_details_tache.dart';
import 'page_profil.dart';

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

  void changerStatut(int index, bool? estTerminee) {
    if (estTerminee == null) return;

    final tache = taches[index];

    setState(() {
      taches[index] = Tache(
        titre: tache.titre,
        description: tache.description,
        date: tache.date,
        priorite: tache.priorite,
        estTerminee: estTerminee,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Liste'),
        actions: [
          IconButton(
            tooltip: 'Calendrier',
            icon: const Icon(Icons.calendar_month),
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute(
                  builder: (context) => PageCalendrier(taches: taches),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Profil',
            icon: const Icon(Icons.person),
            onPressed: () async {
              final effacerToutesLesTaches = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (context) => PageProfil(taches: taches),
                ),
              );

              if (effacerToutesLesTaches == true && mounted) {
                setState(() {
                  taches.clear();
                });

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(content: Text('Tâches supprimées')),
                );
              }
            },
          ),
        ],
      ),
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
      body: taches.isEmpty
          ? const Center(child: Text('Aucune tâche pour le moment.'))
          : ListView.builder(
              itemCount: taches.length,
              itemBuilder: (context, index) {
                final tache = taches[index];

                return CarteTache(
                  tache: tache,
                  changerStatut: (estTerminee) {
                    changerStatut(index, estTerminee);
                  },
                  ouvrirDetails: () async {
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
                );
              },
            ),
    );
  }
}
