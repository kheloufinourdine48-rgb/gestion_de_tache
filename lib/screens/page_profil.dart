import 'package:flutter/material.dart';

import 'page_parametres.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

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
