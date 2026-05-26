/// Données locales du planificateur.
/// Ce fichier sera remplacé par des appels API/Firebase par le back-end.
/// Le back-end n'a qu'à respecter la structure Map existante.
class PlannerData {
  static const List<String> cities = [
    'Marrakech', 'Agadir', 'Fès', 'Chefchaouen',
    'Essaouira', 'Merzouga', 'Ifrane', 'Zagora',
  ];

  static const List<String> tranches = [
    'Économique', 'Moyen', 'Luxe',
  ];

  static const Map<String, Map<String, List<Map<String, dynamic>>>> cityData = {
    'Marrakech': {
      'hotels': [
        {'nom': 'Riad Dar Anika', 'prix': 250,  'note': 4.7, 'tranche': 'Économique', 'emoji': '🏨'},
        {'nom': 'Hotel Farouk',   'prix': 450,  'note': 4.5, 'tranche': 'Moyen',      'emoji': '🏩'},
        {'nom': 'La Mamounia',    'prix': 3500, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Visite de la Médina',             'prix': 0,    'note': 4.8, 'tranche': 'Économique', 'emoji': '🕌'},
        {'nom': 'Jardin Majorelle',                'prix': 150,  'note': 4.7, 'tranche': 'Moyen',      'emoji': '🌿'},
        {'nom': 'Montgolfière au lever du soleil', 'prix': 1800, 'note': 5.0, 'tranche': 'Luxe',       'emoji': '🎈'},
      ],
      'restaurants': [
        {'nom': 'Snack Chez Driss', 'prix': 40,  'note': 4.3, 'tranche': 'Économique', 'emoji': '🍽️'},
        {'nom': 'Le Jardin',        'prix': 180, 'note': 4.6, 'tranche': 'Moyen',      'emoji': '🌱'},
        {'nom': 'Dar Yacout',       'prix': 600, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '✨'},
      ],
    },
    'Agadir': {
      'hotels': [
        {'nom': 'Hotel Adrar',     'prix': 200,  'note': 4.2, 'tranche': 'Économique', 'emoji': '🏨'},
        {'nom': 'Riu Tikida Beach','prix': 800,  'note': 4.6, 'tranche': 'Moyen',      'emoji': '🏖️'},
        {'nom': 'Sofitel Agadir',  'prix': 2200, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Plage Agadir',              'prix': 0,   'note': 4.7, 'tranche': 'Économique', 'emoji': '🏄'},
        {'nom': 'Parc Oiseaux du Souss',     'prix': 80,  'note': 4.4, 'tranche': 'Moyen',      'emoji': '🦜'},
        {'nom': 'Jet-ski et Sports nautiques','prix': 500, 'note': 4.6, 'tranche': 'Luxe',      'emoji': '🚤'},
      ],
      'restaurants': [
        {'nom': 'La Scala',     'prix': 60,  'note': 4.1, 'tranche': 'Économique', 'emoji': '🍽️'},
        {'nom': 'Pure Passion', 'prix': 200, 'note': 4.5, 'tranche': 'Moyen',      'emoji': '🌊'},
        {'nom': 'Yacht Club',   'prix': 500, 'note': 4.7, 'tranche': 'Luxe',       'emoji': '⚓'},
      ],
    },
    'Fès': {
      'hotels': [
        {'nom': 'Riad Dar Bensouda', 'prix': 180,  'note': 4.4, 'tranche': 'Économique', 'emoji': '🏨'},
        {'nom': 'Riad Laaroussa',    'prix': 600,  'note': 4.7, 'tranche': 'Moyen',      'emoji': '🏩'},
        {'nom': 'Palais Faraj',      'prix': 2800, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Medina de Fes el-Bali',     'prix': 0,   'note': 4.9, 'tranche': 'Économique', 'emoji': '🕌'},
        {'nom': 'Tanneries Chouara',          'prix': 50,  'note': 4.6, 'tranche': 'Moyen',      'emoji': '🎨'},
        {'nom': 'Cours de cuisine marocaine', 'prix': 400, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '👨‍🍳'},
      ],
      'restaurants': [
        {'nom': 'Cafe Clock',     'prix': 70,  'note': 4.4, 'tranche': 'Économique', 'emoji': '☕'},
        {'nom': 'Restaurant Nur', 'prix': 250, 'note': 4.7, 'tranche': 'Moyen',      'emoji': '🌙'},
        {'nom': 'Dar Roumana',    'prix': 550, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '✨'},
      ],
    },
    'Chefchaouen': {
      'hotels': [
        {'nom': 'Hostal Gernika',      'prix': 120,  'note': 4.3, 'tranche': 'Économique', 'emoji': '🏨'},
        {'nom': 'Riad Dar Echchaouen', 'prix': 380,  'note': 4.6, 'tranche': 'Moyen',      'emoji': '💙'},
        {'nom': 'Lina Ryad et Spa',    'prix': 1200, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Balade dans la Medina bleue', 'prix': 0,   'note': 4.9, 'tranche': 'Économique', 'emoji': '💙'},
        {'nom': 'Randonnee Ras El Maa',        'prix': 100, 'note': 4.7, 'tranche': 'Moyen',      'emoji': '🥾'},
        {'nom': 'Spa traditionnel hammam',     'prix': 300, 'note': 4.6, 'tranche': 'Luxe',       'emoji': '💆'},
      ],
      'restaurants': [
        {'nom': 'Restaurant Tissemlal', 'prix': 50,  'note': 4.5, 'tranche': 'Économique', 'emoji': '🍽️'},
        {'nom': 'Casa Aladdin',         'prix': 150, 'note': 4.6, 'tranche': 'Moyen',      'emoji': '🌟'},
        {'nom': 'Restaurant Populaire', 'prix': 350, 'note': 4.7, 'tranche': 'Luxe',       'emoji': '✨'},
      ],
    },
    'Essaouira': {
      'hotels': [
        {'nom': 'Hotel Smara',        'prix': 150,  'note': 4.1, 'tranche': 'Économique', 'emoji': '🏨'},
        {'nom': 'Riad Al Madina',     'prix': 420,  'note': 4.5, 'tranche': 'Moyen',      'emoji': '🌊'},
        {'nom': 'Heure Bleue Palais', 'prix': 1800, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Remparts et port de peche', 'prix': 0,   'note': 4.7, 'tranche': 'Économique', 'emoji': '⚓'},
        {'nom': 'Cours de kitesurf',         'prix': 350, 'note': 4.8, 'tranche': 'Moyen',      'emoji': '🪁'},
        {'nom': 'Excursion a cheval',        'prix': 600, 'note': 4.7, 'tranche': 'Luxe',       'emoji': '🐎'},
      ],
      'restaurants': [
        {'nom': 'Chez Sam',        'prix': 80,  'note': 4.4, 'tranche': 'Économique', 'emoji': '🐟'},
        {'nom': 'Table by Madada', 'prix': 250, 'note': 4.7, 'tranche': 'Moyen',      'emoji': '🌊'},
        {'nom': 'Taros Cafe',      'prix': 400, 'note': 4.6, 'tranche': 'Luxe',       'emoji': '🌅'},
      ],
    },
    'Merzouga': {
      'hotels': [
        {'nom': 'Auberge Ksar Sania', 'prix': 160,  'note': 4.3, 'tranche': 'Économique', 'emoji': '⛺'},
        {'nom': 'Riad Madu',          'prix': 500,  'note': 4.6, 'tranche': 'Moyen',      'emoji': '🏕️'},
        {'nom': 'Luxury Desert Camp', 'prix': 2000, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Coucher de soleil sur les dunes', 'prix': 0,    'note': 5.0, 'tranche': 'Économique', 'emoji': '🌅'},
        {'nom': 'Balade a dos de chameau',         'prix': 200,  'note': 4.8, 'tranche': 'Moyen',      'emoji': '🐪'},
        {'nom': 'Nuit en bivouac luxe',            'prix': 1200, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '⭐'},
      ],
      'restaurants': [
        {'nom': 'Restaurant local berbere', 'prix': 60,  'note': 4.4, 'tranche': 'Économique', 'emoji': '🍽️'},
        {'nom': 'Cafe Dunes',               'prix': 120, 'note': 4.5, 'tranche': 'Moyen',      'emoji': '☕'},
        {'nom': 'Diner sous les etoiles',   'prix': 450, 'note': 5.0, 'tranche': 'Luxe',       'emoji': '🌠'},
      ],
    },
    'Ifrane': {
      'hotels': [
        {'nom': 'Hotel Perce-Neige', 'prix': 200,  'note': 4.2, 'tranche': 'Économique', 'emoji': '🏔️'},
        {'nom': 'Michlifen Resort',  'prix': 900,  'note': 4.7, 'tranche': 'Moyen',      'emoji': '🎿'},
        {'nom': 'Hotel Ifrane',      'prix': 1500, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Parc National Ifrane',      'prix': 0,   'note': 4.6, 'tranche': 'Économique', 'emoji': '🌲'},
        {'nom': 'Randonnee foret de cedres', 'prix': 120, 'note': 4.7, 'tranche': 'Moyen',      'emoji': '🥾'},
        {'nom': 'Ski a Michlifen',           'prix': 700, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '⛷️'},
      ],
      'restaurants': [
        {'nom': 'Cafe du Parc',         'prix': 50,  'note': 4.2, 'tranche': 'Économique', 'emoji': '☕'},
        {'nom': 'Restaurant La Paix',   'prix': 180, 'note': 4.5, 'tranche': 'Moyen',      'emoji': '🍽️'},
        {'nom': 'Michlifen Restaurant', 'prix': 500, 'note': 4.7, 'tranche': 'Luxe',       'emoji': '✨'},
      ],
    },
    'Zagora': {
      'hotels': [
        {'nom': 'Auberge Chez Ali', 'prix': 130,  'note': 4.1, 'tranche': 'Économique', 'emoji': '🏜️'},
        {'nom': 'Riad Dar Sofian',  'prix': 380,  'note': 4.5, 'tranche': 'Moyen',      'emoji': '🌵'},
        {'nom': 'Kasbah Sahara',    'prix': 1200, 'note': 4.7, 'tranche': 'Luxe',       'emoji': '🏰'},
      ],
      'activites': [
        {'nom': 'Balade dans la palmeraie', 'prix': 0,    'note': 4.5, 'tranche': 'Économique', 'emoji': '🌴'},
        {'nom': 'Excursion desert Chegaga', 'prix': 300,  'note': 4.8, 'tranche': 'Moyen',      'emoji': '🐪'},
        {'nom': 'Camp desert prive',        'prix': 1500, 'note': 4.9, 'tranche': 'Luxe',       'emoji': '⭐'},
      ],
      'restaurants': [
        {'nom': 'Restaurant Kasbah', 'prix': 50,  'note': 4.3, 'tranche': 'Économique', 'emoji': '🍽️'},
        {'nom': 'Chez Youssef',      'prix': 130, 'note': 4.5, 'tranche': 'Moyen',      'emoji': '🌙'},
        {'nom': 'Diner nomade',      'prix': 400, 'note': 4.8, 'tranche': 'Luxe',       'emoji': '🌠'},
      ],
    },
  };
}