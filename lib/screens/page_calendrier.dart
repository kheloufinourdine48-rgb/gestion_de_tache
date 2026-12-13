import 'package:flutter/material.dart';

import '../models/tache.dart';

class PageCalendrier extends StatefulWidget {
  final List<Tache> taches;

  const PageCalendrier({super.key, required this.taches});

  @override
  State<PageCalendrier> createState() => _PageCalendrierState();
}

class _PageCalendrierState extends State<PageCalendrier> {
  DateTime jourSelectionne = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final tachesDuJour = widget.taches
        .where((tache) => DateUtils.isSameDay(tache.date, jourSelectionne))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Calendrier')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CalendarDatePicker(
              initialDate: jourSelectionne,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100, 12, 31),
              onDateChanged: (date) {
                setState(() {
                  jourSelectionne = date;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Tâches du ${jourSelectionne.day}/'
            '${jourSelectionne.month}/${jourSelectionne.year}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (tachesDuJour.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text('Aucune tâche prévue pour ce jour.'),
            ),
          for (final tache in tachesDuJour)
            Card(
              child: ListTile(
                leading: Icon(
                  tache.estTerminee
                      ? Icons.check_box
                      : Icons.check_box_outline_blank,
                ),
                title: Text(tache.titre),
                trailing: Text(tache.priorite),
              ),
            ),
        ],
      ),
    );
  }
}
