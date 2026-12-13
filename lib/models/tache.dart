class Tache {
  final String titre;
  final String description;
  final DateTime date;
  final String priorite;
  final bool estTerminee;

  Tache({
    required this.titre,
    required this.description,
    required this.date,
    required this.priorite,
    required this.estTerminee,
  });
}
