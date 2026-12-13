import 'package:flutter/material.dart';

import 'screens/page_liste_taches.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion de tâches',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D6ECD)),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const PageListeTaches(),
    );
  }
}
