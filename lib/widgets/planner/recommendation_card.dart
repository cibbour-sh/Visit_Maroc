import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Carte de recommandation pour un hotel, une activite ou un restaurant.
class RecommendationCard extends StatelessWidget {
  final String label;
  final Map<String, dynamic> item;
  final Color backgroundColor;
  final String priceUnit;

  const RecommendationCard({
    super.key,
    required this.label,
    required this.item,
    required this.backgroundColor,
    required this.priceUnit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(
            item['emoji'],
            style: const TextStyle(fontSize: 36),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textLight,
                  ),
                ),
                Text(
                  item['nom'],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textDark,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppTheme.gold, size: 14),
                    const SizedBox(width: 2),
                    Text(
                      '${item['note']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${item['prix']} DH/$priceUnit',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item['tranche'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}