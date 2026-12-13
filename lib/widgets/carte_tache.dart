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
    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Checkbox(value: tache.estTerminee, onChanged: changerStatut),
        title: Text(tache.titre),
        subtitle: Text(
          '${tache.date.day}/${tache.date.month}/${tache.date.year}',
        ),
        trailing: Text(tache.priorite),
        onTap: ouvrirDetails,
      ),
    );
  }
}
