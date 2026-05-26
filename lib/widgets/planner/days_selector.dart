import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'or_separator.dart';

/// Selecteur de duree du sejour.
/// Propose des boutons rapides (1j a 7j) et un champ de saisie libre.
class DaysSelector extends StatelessWidget {
  final int selectedDays;
  final TextEditingController daysController;
  final ValueChanged<int> onDaySelected;
  final ValueChanged<String> onCustomDayChanged;

  static const List<int> quickDays = [1, 2, 3, 4, 5, 7];

  const DaysSelector({
    super.key,
    required this.selectedDays,
    required this.daysController,
    required this.onDaySelected,
    required this.onCustomDayChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Duree du sejour',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),

        // Boutons de selection rapide
        Row(
          children: quickDays.map((day) {
            final isSelected =
                selectedDays == day && daysController.text.isEmpty;
            return GestureDetector(
              onTap: () => onDaySelected(day),
              child: Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0D000000), blurRadius: 6),
                  ],
                ),
                child: Text(
                  '${day}j',
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 12),
        const OrSeparator(),
        const SizedBox(height: 12),

        // Champ de saisie libre pour un nombre de jours personnalise
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Color(0x0D000000), blurRadius: 8),
            ],
          ),
          child: TextField(
            controller: daysController,
            keyboardType: TextInputType.number,
            onChanged: onCustomDayChanged,
            decoration: const InputDecoration(
              hintText: 'Ou saisir un nombre de jours...',
              hintStyle: TextStyle(color: AppTheme.textLight, fontSize: 13),
              prefixIcon: Icon(Icons.calendar_today, color: AppTheme.primary),
              suffixText: 'jours',
              border: InputBorder.none,
              contentPadding:
              EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}