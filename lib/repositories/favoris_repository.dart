import 'package:flutter/material.dart';

// Gere la liste des favoris et notifie les widgets
// qui l'ecoutent a chaque ajout ou suppression
class FavorisRepository extends ChangeNotifier {
  final List<Map<String, dynamic>> _favoris = [];

  List<Map<String, dynamic>> get favoris => List.unmodifiable(_favoris);

  // Verifie si une destination est deja dans les favoris
  bool isFavori(String nom) {
    return _favoris.any((f) => f['nom'] == nom);
  }

  // Ajoute ou supprime selon l'etat actuel
  void toggleFavori(Map<String, dynamic> destination) {
    if (isFavori(destination['nom'])) {
      _favoris.removeWhere((f) => f['nom'] == destination['nom']);
    } else {
      _favoris.add(destination);
    }
    notifyListeners();
  }
}