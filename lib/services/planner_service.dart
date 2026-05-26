import '../data/planner_data.dart';

/// Service contenant toute la logique metier du planificateur.
/// Completement independant de l'UI — facile a tester et modifier.
class PlannerService {

  /// Convertit un budget numerique en nom de tranche.
  static String getTranche(int budget) {
    if (budget < 500)  return 'Economique';
    if (budget < 1500) return 'Moyen';
    return 'Luxe';
  }

  /// Retourne la meilleure option d'une tranche donnee (note la plus haute).
  /// Si aucune option de la tranche n'existe, retourne la premiere disponible.
  static Map<String, dynamic>? getBestOption(
      List<Map<String, dynamic>> options,
      String tranche,
      ) {
    final filtered = options.where((o) => o['tranche'] == tranche).toList();
    if (filtered.isEmpty) return options.isNotEmpty ? options.first : null;
    filtered.sort((a, b) =>
        (b['note'] as double).compareTo(a['note'] as double));
    return filtered.first;
  }

  /// Retourne toutes les options d'une tranche donnee.
  /// Utile pour varier les activites et restaurants par jour.
  static List<Map<String, dynamic>> getOptionsByTranche(
      List<Map<String, dynamic>> options,
      String tranche,
      ) {
    final filtered = options.where((o) => o['tranche'] == tranche).toList();
    return filtered.isEmpty ? options : filtered;
  }

  /// Calcule le cout total estime pour un sejour.
  static int calculateTotal({
    required Map<String, dynamic> hotel,
    required Map<String, dynamic> activite,
    required Map<String, dynamic> restaurant,
    required int days,
  }) {
    return (hotel['prix'] as int) * days +
        (activite['prix'] as int) * days +
        (restaurant['prix'] as int) * days * 2;
  }

  /// Determine la tranche finale en respectant le budget saisi manuellement.
  /// Descend de Luxe vers Moyen vers Economique si le total depasse le budget.
  static String getFinalTranche({
    required String city,
    required int days,
    required String? selectedTranche,
    required int manualBudget,
  }) {
    // Si l'utilisateur a clique sur un bouton de tranche, on l'utilise directement
    if (selectedTranche != null) return selectedTranche;

    // Sinon on calcule depuis le budget saisi
    String tranche = getTranche(manualBudget);

    if (manualBudget <= 0) return tranche;

    final data = PlannerData.cityData[city];
    if (data == null) return tranche;

    // Fonction locale pour calculer le total d'une tranche
    int calcTotal(String t) {
      final hotel      = getBestOption(data['hotels']!,      t);
      final activite   = getBestOption(data['activites']!,   t);
      final restaurant = getBestOption(data['restaurants']!, t);
      if (hotel == null || activite == null || restaurant == null) return 0;
      return calculateTotal(
        hotel: hotel,
        activite: activite,
        restaurant: restaurant,
        days: days,
      );
    }

    // Descend de tranche si le total depasse le budget
    if (calcTotal(tranche) > manualBudget) {
      if (tranche == 'Luxe' && calcTotal('Moyen') <= manualBudget) {
        return 'Moyen';
      }
      return 'Economique';
    }

    return tranche;
  }
}