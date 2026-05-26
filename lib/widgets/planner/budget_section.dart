import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/planner_data.dart';
import 'or_separator.dart';

/// Section de selection du budget.
/// Propose trois tranches predefinies et un champ de saisie libre.
class BudgetSection extends StatelessWidget {
  final String? selectedTranche;
  final TextEditingController budgetController;
  final bool canGenerate;
  final ValueChanged<String> onTrancheSelected;
  final ValueChanged<String> onBudgetChanged;
  final VoidCallback onGenerate;

  const BudgetSection({
    super.key,
    required this.selectedTranche,
    required this.budgetController,
    required this.canGenerate,
    required this.onTrancheSelected,
    required this.onBudgetChanged,
    required this.onGenerate,
  });

  /// Couleur associee a chaque tranche de budget.
  Color _trancheColor(String tranche) {
    switch (tranche) {
      case 'Economique': return AppTheme.primary;
      case 'Moyen':      return const Color(0xFFFF9800);
      default:           return AppTheme.gold;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Budget (par personne)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),

        // Boutons de selection de tranche
        Row(
          children: PlannerData.tranches.map((tranche) {
            final isSelected = selectedTranche == tranche;
            final color = _trancheColor(tranche);
            return Expanded(
              child: GestureDetector(
                onTap: () => onTrancheSelected(tranche),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? color : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? color : Colors.grey.shade200,
                    ),
                    boxShadow: const [
                      BoxShadow(color: Color(0x0D000000), blurRadius: 6),
                    ],
                  ),
                  child: Text(
                    tranche,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 12),
        const OrSeparator(),
        const SizedBox(height: 12),

        // Champ de saisie libre du montant
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Color(0x0D000000), blurRadius: 8),
            ],
          ),
          child: TextField(
            controller: budgetController,
            keyboardType: TextInputType.number,
            onChanged: onBudgetChanged,
            decoration: const InputDecoration(
              hintText: 'Ou saisir un montant en DH...',
              hintStyle: TextStyle(color: AppTheme.textLight, fontSize: 13),
              prefixIcon: Icon(Icons.attach_money, color: AppTheme.primary),
              suffixText: 'DH',
              border: InputBorder.none,
              contentPadding:
              EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Bouton de generation de l'itineraire
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: canGenerate ? onGenerate : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Generer mon itineraire',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}