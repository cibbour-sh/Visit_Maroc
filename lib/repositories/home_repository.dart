import 'package:flutter/material.dart';

// Contient toutes les donnees statiques de l'ecran d'accueil.
// Quand la base de donnees sera branchee, seul ce fichier sera modifie.
class HomeRepository {
  HomeRepository._();

  static List<Map<String, dynamic>> getFeatured() => [
    {
      'nom': 'Marrakech',
      'description': 'La ville rouge',
      'emoji': '🕌',
      'couleur': const Color(0xFFE8D5C4),
      'image': 'assets/images/Marrakech.png',
      'tag': 'Populaire',
      'categorie': 'Culture',
      'note': '4.9',
      'lat': 31.6295,
      'lng': -7.9811,
      'longDescription': 'Marrakech, la ville rouge, est le cœur culturel du Maroc. Ses souks animés, ses palais somptueux et la place Jemaa el-Fna en font une destination incontournable.',
    },
    {
      'nom': 'Chefchaouen',
      'description': 'La ville bleue',
      'emoji': '💙',
      'couleur': const Color(0xFFC4D4E8),
      'image': 'assets/images/Chefchaouen.png',
      'tag': 'Coup de cœur',
      'categorie': 'Montagne',
      'note': '4.9',
      'lat': 35.1688,
      'lng': -5.2694,
      'longDescription': 'Chefchaouen est célèbre pour ses ruelles et façades peintes en bleu azur. Nichée dans les montagnes du Rif, cette médina magique attire des voyageurs du monde entier.',
    },
    {
      'nom': 'Essaouira',
      'description': 'La ville du vent',
      'emoji': '🌊',
      'couleur': const Color(0xFFC4E8E4),
      'image': 'assets/images/Essaouira.png',
      'tag': 'Nature',
      'categorie': 'Plage',
      'note': '4.7',
      'lat': 31.5085,
      'lng': -9.7595,
      'longDescription': 'Essaouira est une cité côtière historique classée au patrimoine mondial de l\'UNESCO. Ses remparts face à l\'Atlantique en font une ville unique.',
    },
  ];

  static List<Map<String, dynamic>> getHotels() => [
    {
      'nom': 'La Mamounia',
      'ville': 'Marrakech',
      'stars': 5,
      'image': 'assets/images/Mamouniya.png',
      'categorie': 'Luxe',
      'disponible': true,
    },
    {
      'nom': 'Riad Fes',
      'ville': 'Fès',
      'stars': 5,
      'image': 'assets/images/Marrakech.png',
      'categorie': 'Riad',
      'disponible': true,
    },
    {
      'nom': 'Sofitel Agadir',
      'ville': 'Agadir',
      'stars': 5,
      'image': 'assets/images/Essaouira.png',
      'categorie': 'Resort',
      'disponible': false,
    },
  ];

  static List<Map<String, dynamic>> getActivites() => [
    {
      'nom': 'Désert de Merzouga',
      'type': 'Aventure',
      'emoji': '🐪',
      'image': 'assets/images/desert.png',
      'couleur': const Color(0xFFE8D5C4),
    },
    {
      'nom': 'Surf à Taghazout',
      'type': 'Sport',
      'emoji': '🏄',
      'image': 'assets/images/Essaouira.png',
      'couleur': const Color(0xFFC4D4E8),
    },
    {
      'nom': 'Randonnée Atlas',
      'type': 'Nature',
      'emoji': '🏔️',
      'image': 'assets/images/Chefchaouen.png',
      'couleur': const Color(0xFFD4E8C4),
    },
  ];

  static List<Map<String, dynamic>> getMonuments() => [
    {
      'nom': 'Hassan II',
      'ville': 'Casablanca',
      'emoji': '🕌',
      'image': 'assets/images/mosque2.png',
    },
    {
      'nom': 'Koutoubia',
      'ville': 'Marrakech',
      'emoji': '🗼',
      'image': 'assets/images/Marrakech.png',
    },
    {
      'nom': 'Volubilis',
      'ville': 'Meknès',
      'emoji': '🏛️',
      'image': 'assets/images/Chefchaouen.png',
    },
  ];
}