import '../models/destination.dart';

class DestinationService {
  // ✅ Source unique de toutes les destinations
  // Quand Firebase sera connecté, cette liste viendra de Firestore
  static List<Destination> getAll() {
    return [
      Destination(
        nom: 'Marrakech',
        description: 'La ville rouge, cœur culturel du Maroc',
        longDescription: 'Marrakech, la ville rouge, est le cœur culturel du Maroc. Ses souks animés, ses palais somptueux, la place Jemaa el-Fna et ses jardins luxuriants en font l\'une des destinations les plus visitées d\'Afrique.',
        categorie: 'Culture',
        emoji: '🕌',
        image: 'assets/images/Marrakech.png',
        note: 4.9,
        lat: 31.6295,
        lng: -7.9811,
      ),
      Destination(
        nom: 'Chefchaouen',
        description: 'La perle bleue du Rif',
        longDescription: 'Chefchaouen, la perle bleue du Rif, est célèbre pour ses rues et façades peintes en bleu azur. Nichée dans les montagnes du Rif, cette médina magique attire des voyageurs du monde entier.',
        categorie: 'Montagne',
        emoji: '💙',
        image: 'assets/images/Chefchaouen.png',
        note: 4.9,
        lat: 35.1688,
        lng: -5.2694,
      ),
      Destination(
        nom: 'Essaouira',
        description: 'La ville du vent et des artistes',
        longDescription: 'Essaouira, surnommée la ville des vents, est une cité côtière historique classée au patrimoine mondial de l\'UNESCO. Ses ruelles bleues et blanches et ses remparts face à l\'Atlantique en font une destination envoûtante.',
        categorie: 'Plage',
        emoji: '🌊',
        image: 'assets/images/Essaouira.png',
        note: 4.7,
        lat: 31.5085,
        lng: -9.7595,
      ),
      Destination(
        nom: 'Agadir',
        description: 'Plages magnifiques et soleil toute l\'année',
        longDescription: 'Agadir est une ville côtière connue pour ses longues plages de sable doré et son climat ensoleillé toute l\'année. Reconstruite après le séisme de 1960, elle offre une architecture moderne et une ambiance balnéaire unique.',
        categorie: 'Plage',
        emoji: '🏖️',
        image: 'assets/images/Essaouira.png',
        note: 4.8,
        lat: 30.4278,
        lng: -9.5981,
      ),
      Destination(
        nom: 'Fès',
        description: 'La médina la plus ancienne du monde',
        longDescription: 'Fès abrite la plus ancienne université du monde et la médina la mieux préservée au monde. Ses ruelles millénaires, ses tanneries colorées et ses monuments islamiques en font la capitale spirituelle du Maroc.',
        categorie: 'Culture',
        emoji: '🏛️',
        image: 'assets/images/mosque2.png',
        note: 4.8,
        lat: 34.0181,
        lng: -5.0078,
      ),
      Destination(
        nom: 'Merzouga',
        description: 'Les dunes dorées du Sahara',
        longDescription: 'Merzouga est la porte du Sahara marocain. Ses dunes d\'Erg Chebbi s\'élèvent jusqu\'à 150 mètres et offrent des levers de soleil spectaculaires. Une nuit en bivouac sous les étoiles du désert est une expérience inoubliable.',
        categorie: 'Désert',
        emoji: '🐪',
        image: 'assets/images/desert.png',
        note: 4.9,
        lat: 31.0998,
        lng: -4.0137,
      ),
      Destination(
        nom: 'Ifrane',
        description: 'La petite Suisse du Maroc',
        longDescription: 'Ifrane est une ville de montagne surnommée la petite Suisse du Maroc. Avec ses chalets européens, ses forêts de cèdres et ses paysages enneigés en hiver, elle offre une atmosphère unique et reposante.',
        categorie: 'Montagne',
        emoji: '🏔️',
        image: 'assets/images/Chefchaouen.png',
        note: 4.6,
        lat: 33.5228,
        lng: -5.1072,
      ),
      Destination(
        nom: 'Zagora',
        description: 'Porte du désert marocain',
        longDescription: 'Zagora, porte du désert marocain, est le point de départ des caravanes vers Tombouctou. Entourée de palmiers et de dunes, elle offre une atmosphère saharienne authentique.',
        categorie: 'Désert',
        emoji: '🌵',
        image: 'assets/images/desert.png',
        note: 4.5,
        lat: 30.3288,
        lng: -5.8373,
      ),
    ];
  }

  // ✅ Filtrer par catégorie
  static List<Destination> getByCategorie(String categorie) {
    if (categorie == 'Tout') return getAll();
    return getAll().where((d) => d.categorie == categorie).toList();
  }

  // ✅ Recherche par nom ou description
  static List<Destination> search(String query) {
    if (query.isEmpty) return [];
    final q = query.toLowerCase();
    return getAll().where((d) =>
    d.nom.toLowerCase().contains(q) ||
        d.description.toLowerCase().contains(q) ||
        d.categorie.toLowerCase().contains(q)
    ).toList();
  }
}