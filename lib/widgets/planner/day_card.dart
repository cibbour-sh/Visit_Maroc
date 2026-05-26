import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Carte representant un jour dans l'itineraire suggere.
class DayCard extends StatelessWidget {
  final int dayNumber;
  final Map<String, dynamic> hotel;
  final Map<String, dynamic> activite;
  final Map<String, dynamic> restaurant;

  const DayCard({
    super.key,
    required this.dayNumber,
    required this.hotel,
    required this.activite,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge du numero de jour
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Jour $dayNumber',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Matin : check-in le premier jour, exploration libre ensuite
          _buildDayItem(
            moment: 'Matin',
            titre: dayNumber == 1
                ? '${hotel['emoji']} ${hotel['nom']}'
                : 'Exploration libre',
            detail: dayNumber == 1
                ? 'Check-in et installation'
                : 'Balade a votre rythme',
          ),

          // Apres-midi : activite
          _buildDayItem(
            moment: 'Apres-midi',
            titre: '${activite['emoji']} ${activite['nom']}',
            detail: activite['prix'] == 0
                ? 'Gratuit'
                : '${activite['prix']} DH/pers',
          ),

          // Soir : restaurant
          _buildDayItem(
            moment: 'Soir',
            titre: '${restaurant['emoji']} ${restaurant['nom']}',
            detail: '${restaurant['prix']} DH/pers',
          ),
        ],
      ),
    );
  }

  /// Construit une ligne de l'itineraire journalier.
  Widget _buildDayItem({
    required String moment,
    required String titre,
    required String detail,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              moment,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textLight,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}