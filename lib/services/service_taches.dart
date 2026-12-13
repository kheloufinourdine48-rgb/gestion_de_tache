import '../models/tache.dart';

class ServiceTaches {
  final List<Tache> _taches;

  ServiceTaches(List<Tache> tachesInitiales)
    : _taches = List<Tache>.of(tachesInitiales);

  List<Tache> get taches => List<Tache>.unmodifiable(_taches);

  void ajouter(Tache tache) {
    _taches.add(tache);
  }

  void modifier(Tache ancienneTache, Tache nouvelleTache) {
    final index = _taches.indexOf(ancienneTache);
    if (index != -1) {
      _taches[index] = nouvelleTache;
    }
  }

  void supprimer(Tache tache) {
    _taches.remove(tache);
  }

  void toutEffacer() {
    _taches.clear();
  }
}
