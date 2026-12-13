import 'package:flutter/material.dart';

import '../models/tache.dart';

class PageListeTaches extends StatelessWidget {
  PageListeTaches({super.key});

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
      appBar: AppBar(title: Text('Ma Liste')),
      body: ListView.builder(
        itemCount: taches.length,
        itemBuilder: (context, index) {
          final tache = taches[index];

          return Card(
            elevation: 3,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(tache.titre),
              subtitle: Text(
                '${tache.date.day}/${tache.date.month}/${tache.date.year}',
              ),
              trailing: Text(tache.priorite),
            ),
          );
        },
      ),
    );
  }
}
