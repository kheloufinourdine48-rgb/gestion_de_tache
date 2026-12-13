import 'package:flutter/material.dart';

import '../models/tache.dart';
import '../services/service_taches.dart';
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
  String recherche = '';
  String filtre = 'Toutes';

  final ServiceTaches serviceTaches = ServiceTaches([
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
  ]);

  void changerStatut(Tache tache, bool? estTerminee) {
    if (estTerminee == null) return;

    final tacheModifiee = Tache(
      titre: tache.titre,
      description: tache.description,
      date: tache.date,
      priorite: tache.priorite,
      estTerminee: estTerminee,
    );

    setState(() {
      serviceTaches.modifier(tache, tacheModifiee);
    });
  }

  Future<void> ouvrirDetails(Tache tache) async {
    final resultat = await Navigator.push<Object>(
      context,
      MaterialPageRoute(builder: (context) => PageDetailsTache(tache: tache)),
    );

    if (!mounted) return;

    if (resultat == true) {
      setState(() {
        serviceTaches.supprimer(tache);
      });
    } else if (resultat is Tache) {
      setState(() {
        serviceTaches.modifier(tache, resultat);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final taches = serviceTaches.taches;
    final tachesAffichees = taches.where((tache) {
      final titreCorrespond = tache.titre.toLowerCase().contains(recherche);
      final statutCorrespond =
          filtre == 'Toutes' ||
          (filtre == 'À faire' && !tache.estTerminee) ||
          (filtre == 'Terminées' && tache.estTerminee);

      return titreCorrespond && statutCorrespond;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Ma Liste')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendrier',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
        onTap: (index) async {
          if (index == 1) {
            Navigator.push<void>(
              context,
              MaterialPageRoute(
                builder: (context) => PageCalendrier(taches: taches),
              ),
            );
          } else if (index == 2) {
            final effacerToutesLesTaches = await Navigator.push<bool>(
              context,
              MaterialPageRoute(
                builder: (context) => PageProfil(taches: taches),
              ),
            );

            if (effacerToutesLesTaches == true && mounted) {
              setState(() {
                serviceTaches.toutEffacer();
              });

              await showDialog<void>(
                context: this.context,
                builder: (dialogContext) {
                  return AlertDialog(
                    icon: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 48,
                    ),
                    title: const Text('Tâches supprimées'),
                    content: const Text(
                      'Toutes les tâches ont été supprimées de la liste.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('OK'),
                      ),
                    ],
                  );
                },
              );
            }
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouvelleTache = await Navigator.push<Tache>(
            context,
            MaterialPageRoute(builder: (context) => const PageAjouterTache()),
          );

          if (nouvelleTache != null && mounted) {
            setState(() {
              serviceTaches.ajouter(nouvelleTache);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Rechercher une tâche...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (valeur) {
                setState(() {
                  recherche = valeur.trim().toLowerCase();
                });
              },
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final option in ['Toutes', 'À faire', 'Terminées'])
                ChoiceChip(
                  label: Text(option),
                  selected: filtre == option,
                  onSelected: (_) {
                    setState(() {
                      filtre = option;
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: tachesAffichees.isEmpty
                ? Center(
                    child: Text(
                      taches.isEmpty
                          ? 'Aucune tâche pour le moment.'
                          : 'Aucune tâche ne correspond.',
                    ),
                  )
                : ListView.builder(
                    itemCount: tachesAffichees.length,
                    itemBuilder: (context, index) {
                      final tache = tachesAffichees[index];

                      return CarteTache(
                        tache: tache,
                        changerStatut: (estTerminee) {
                          changerStatut(tache, estTerminee);
                        },
                        ouvrirDetails: () => ouvrirDetails(tache),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
