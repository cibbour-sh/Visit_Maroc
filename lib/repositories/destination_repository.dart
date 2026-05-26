import '../models/destination.dart';

abstract class IDestinationRepository {
  Future<List<Destination>> getDestinations();
  Future<Destination?> getDestinationByNom(String nom);
  Future<List<Destination>> getDestinationsByCategorie(String categorie);
  Future<List<Destination>> searchDestinations(String query);
}

class DestinationRepository implements IDestinationRepository {

  List<Destination>? _cache;

  @override
  Future<List<Destination>> getDestinations() async {
    if (_cache != null) return _cache!;
    _cache = _localDestinations;
    return _cache!;
  }

  @override
  Future<Destination?> getDestinationByNom(String nom) async {
    final list = await getDestinations();
    try {
      return list.firstWhere((d) => d.nom == nom);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Destination>> getDestinationsByCategorie(String categorie) async {
    final list = await getDestinations();
    if (categorie == 'Tout') return list;
    return list.where((d) => d.categorie == categorie).toList();
  }

  @override
  Future<List<Destination>> searchDestinations(String query) async {
    final list = await getDestinations();
    final q = query.toLowerCase();
    return list.where((d) =>
    d.nom.toLowerCase().contains(q) ||
        d.description.toLowerCase().contains(q) ||
        d.categorie.toLowerCase().contains(q)
    ).toList();
  }

  // ✅ Données locales — le back-end remplacera UNIQUEMENT cette liste
  // par des appels Firebase/API sans toucher au reste du code
  static final List<Destination> _localDestinations = [
    Destination(
      nom:             'Marrakech',
      description:     'La ville rouge, cœur culturel du Maroc',
      longDescription: 'Marrakech est une ville impériale du Maroc, connue pour sa médina animée, ses souks colorés et ses monuments historiques comme la Koutoubia.',
      categorie:       'Culture',
      emoji:           '🕌',
      image:           'assets/images/Marrakech.png',
      note:            4.9,
      lat:             31.6295,
      lng:             -7.9811,
    ),
    Destination(
      nom:             'Chefchaouen',
      description:     'La perle bleue du Rif',
      longDescription: 'Chefchaouen est une ville du nord du Maroc célèbre pour ses ruelles et bâtiments peints en bleu, nichée dans les montagnes du Rif.',
      categorie:       'Montagne',
      emoji:           '💙',
      image:           'assets/images/Chefchaouen.png',
      note:            4.9,
      lat:             35.1688,
      lng:             -5.2636,
    ),
    Destination(
      nom:             'Essaouira',
      description:     'La ville du vent et des artistes',
      longDescription: 'Essaouira est une ville côtière du Maroc connue pour ses remparts portugais, son port de pêche et son ambiance artistique bohème.',
      categorie:       'Plage',
      emoji:           '🌊',
      image:           'assets/images/Essaouira.png',
      note:            4.7,
      lat:             31.5085,
      lng:             -9.7595,
    ),
    Destination(
      nom:             'Agadir',
      description:     'Plages magnifiques et soleil toute l\'année',
      longDescription: 'Agadir est une ville balnéaire du sud du Maroc réputée pour ses longues plages de sable fin, son climat ensoleillé et ses infrastructures modernes.',
      categorie:       'Plage',
      emoji:           '🏖️',
      image:           'assets/images/Essaouira.png',
      note:            4.8,
      lat:             30.4278,
      lng:             -9.5981,
    ),
    Destination(
      nom:             'Fès',
      description:     'La médina la plus ancienne du monde',
      longDescription: 'Fès est l\'une des villes impériales du Maroc, abritant la plus ancienne université du monde et une médina classée au patrimoine mondial de l\'UNESCO.',
      categorie:       'Culture',
      emoji:           '🏛️',
      image:           'assets/images/mosque2.png',
      note:            4.8,
      lat:             34.0181,
      lng:             -5.0078,
    ),
    Destination(
      nom:             'Merzouga',
      description:     'Les dunes dorées du Sahara',
      longDescription: 'Merzouga est un village du sud-est du Maroc aux portes du désert du Sahara, célèbre pour ses immenses dunes de sable de l\'Erg Chebbi.',
      categorie:       'Désert',
      emoji:           '🐪',
      image:           'assets/images/desert.png',
      note:            4.9,
      lat:             31.0800,
      lng:             -3.9732,
    ),
    Destination(
      nom:             'Ifrane',
      description:     'La petite Suisse du Maroc',
      longDescription: 'Ifrane est une ville de montagne du Moyen Atlas connue pour son architecture européenne, ses forêts de cèdres et sa station de ski de Michlifen.',
      categorie:       'Montagne',
      emoji:           '🏔️',
      image:           'assets/images/Chefchaouen.png',
      note:            4.6,
      lat:             33.5333,
      lng:             -5.1167,
    ),
    Destination(
      nom:             'Zagora',
      description:     'Porte du désert marocain',
      longDescription: 'Zagora est une ville de la vallée du Drâa, point de départ traditionnel des caravanes vers Tombouctou et porte d\'entrée vers le désert marocain.',
      categorie:       'Désert',
      emoji:           '🌵',
      image:           'assets/images/desert.png',
      note:            4.5,
      lat:             30.3322,
      lng:             -5.8377,
    ),
  ];
}