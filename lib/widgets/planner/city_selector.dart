import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/planner_data.dart';

/// Dropdown de selection de la ville de destination.
class CitySelector extends StatelessWidget {
  final String? selectedCity;
  final ValueChanged<String?> onChanged;

  const CitySelector({
    super.key,
    required this.selectedCity,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Destination',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedCity,
              hint: const Text(
                'Choisir une ville',
                style: TextStyle(color: AppTheme.textLight),
              ),
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppTheme.primary,
              ),
              items: PlannerData.cities
                  .map((city) => DropdownMenuItem(
                value: city,
                child: Text(
                  city,
                  style: const TextStyle(color: AppTheme.textDark),
                ),
              ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}