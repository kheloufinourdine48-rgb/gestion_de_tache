import 'package:flutter/material.dart';

import '../models/tache.dart';

class PageAjouterTache extends StatefulWidget {
  final Tache? tache;

  const PageAjouterTache({super.key, this.tache});

  @override
  State<PageAjouterTache> createState() => _PageAjouterTacheState();
}

class _PageAjouterTacheState extends State<PageAjouterTache> {
  final _formKey = GlobalKey<FormState>();
  final _titreController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _date = DateTime.now();
  String _priorite = 'Moyenne';

  @override
  void initState() {
    super.initState();

    final tache = widget.tache;
    if (tache != null) {
      _titreController.text = tache.titre;
      _descriptionController.text = tache.description;
      _date = tache.date;
      _priorite = tache.priorite;
    }
  }

  @override
  void dispose() {
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tache == null ? 'Ajouter une tâche' : 'Modifier la tâche',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _titreController,
              decoration: const InputDecoration(
                labelText: 'Titre de la tâche',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Veuillez saisir un titre';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description (optionnelle)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () async {
                final dateChoisie = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100, 12, 31),
                );

                if (dateChoisie != null && mounted) {
                  setState(() {
                    _date = dateChoisie;
                  });
                }
              },
              child: Text('Date : ${_date.day}/${_date.month}/${_date.year}'),
            ),
            const SizedBox(height: 20),
            const Text('Priorité'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                for (final priorite in ['Haute', 'Moyenne', 'Basse'])
                  ChoiceChip(
                    label: Text(priorite),
                    selected: _priorite == priorite,
                    backgroundColor: priorite == 'Haute'
                        ? Colors.red.shade50
                        : priorite == 'Moyenne'
                        ? Colors.yellow.shade50
                        : Colors.lightBlue.shade50,
                    selectedColor: priorite == 'Haute'
                        ? Colors.red.shade200
                        : priorite == 'Moyenne'
                        ? Colors.yellow.shade200
                        : Colors.lightBlue.shade200,
                    labelStyle: const TextStyle(color: Colors.black87),
                    onSelected: (_) {
                      setState(() {
                        _priorite = priorite;
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final tache = Tache(
                    titre: _titreController.text.trim(),
                    description: _descriptionController.text.trim(),
                    date: _date,
                    priorite: _priorite,
                    estTerminee: widget.tache?.estTerminee ?? false,
                  );

                  Navigator.pop(context, tache);
                }
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
