import 'package:flutter/material.dart';

import '../models/tache.dart';

class CarteTache extends StatelessWidget {
  final Tache tache;
  final VoidCallback ouvrirDetails;
  final ValueChanged<bool?> changerStatut;

  const CarteTache({
    super.key,
    required this.tache,
    required this.ouvrirDetails,
    required this.changerStatut,
  });

  @override
  Widget build(BuildContext context) {
    final Color fondPriorite;
    final Color textePriorite;

    if (tache.priorite == 'Haute') {
      fondPriorite = Colors.red.shade100;
      textePriorite = Colors.red.shade900;
    } else if (tache.priorite == 'Moyenne') {
      fondPriorite = Colors.green.shade100;
      textePriorite = Colors.green.shade900;
    } else {
      fondPriorite = Colors.lightBlue.shade100;
      textePriorite = Colors.blue.shade900;
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Checkbox(value: tache.estTerminee, onChanged: changerStatut),
        title: Text(tache.titre),
        subtitle: Text(
          '${tache.date.day}/${tache.date.month}/${tache.date.year}',
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: fondPriorite,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(tache.priorite, style: TextStyle(color: textePriorite)),
        ),
        onTap: ouvrirDetails,
      ),
    );
  }
}
