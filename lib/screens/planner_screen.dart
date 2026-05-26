import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../data/planner_data.dart';
import '../services/planner_service.dart';
import '../widgets/planner/planner_header.dart';
import '../widgets/planner/city_selector.dart';
import '../widgets/planner/days_selector.dart';
import '../widgets/planner/budget_section.dart';
import '../widgets/planner/results_summary.dart';
import '../widgets/planner/day_card.dart';
import '../widgets/planner/recommendation_card.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {

  String? _selectedCity;
  String? _selectedTranche;
  bool    _showResults = false;
  int     _selectedDays = 2;

  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _daysController   = TextEditingController();

  /// Tranche finale calculee par le service en respectant le budget.
  String get _finalTranche => PlannerService.getFinalTranche(
    city:             _selectedCity ?? '',
    days:             _selectedDays,
    selectedTranche:  _selectedTranche,
    manualBudget:     int.tryParse(_budgetController.text) ?? 0,
  );

  /// Total estime calcule par le service.
  int get _totalEstime {
    if (_selectedCity == null) return 0;
    final data    = PlannerData.cityData[_selectedCity]!;
    final tranche = _finalTranche;
    final hotel      = PlannerService.getBestOption(data['hotels']!,      tranche);
    final activite   = PlannerService.getBestOption(data['activites']!,   tranche);
    final restaurant = PlannerService.getBestOption(data['restaurants']!, tranche);
    if (hotel == null || activite == null || restaurant == null) return 0;
    return PlannerService.calculateTotal(
      hotel: hotel, activite: activite, restaurant: restaurant, days: _selectedDays,
    );
  }

  /// Reinitialise tous les champs du formulaire.
  void _reset() {
    setState(() {
      _selectedCity    = null;
      _selectedTranche = null;
      _showResults     = false;
      _selectedDays    = 2;
      _budgetController.clear();
      _daysController.clear();
    });
  }

  @override
  void dispose() {
    _budgetController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const PlannerHeader(),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    if (!_showResults) ...[
                      CitySelector(
                        selectedCity: _selectedCity,
                        onChanged: (val) => setState(() {
                          _selectedCity = val;
                          _showResults  = false;
                        }),
                      ),
                      const SizedBox(height: 20),
                      DaysSelector(
                        selectedDays:       _selectedDays,
                        daysController:     _daysController,
                        onDaySelected:      (day) => setState(() {
                          _selectedDays = day;
                          _daysController.clear();
                          _showResults  = false;
                        }),
                        onCustomDayChanged: (val) {
                          final days = int.tryParse(val);
                          if (days != null && days > 0) {
                            setState(() {
                              _selectedDays = days;
                              _showResults  = false;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      BudgetSection(
                        selectedTranche:  _selectedTranche,
                        budgetController: _budgetController,
                        canGenerate: _selectedCity != null &&
                            (_selectedTranche != null ||
                                _budgetController.text.isNotEmpty),
                        onTrancheSelected: (t) => setState(() {
                          _selectedTranche = t;
                          _budgetController.clear();
                          _showResults     = false;
                        }),
                        onBudgetChanged: (_) => setState(() {
                          _selectedTranche = null;
                          _showResults     = false;
                        }),
                        onGenerate: () => setState(() => _showResults = true),
                      ),
                    ],
                    if (_showResults && _selectedCity != null)
                      _buildResults(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Construit la section des resultats apres generation de l'itineraire.
  Widget _buildResults() {
    final data       = PlannerData.cityData[_selectedCity]!;
    final tranche    = _finalTranche;
    final hotel      = PlannerService.getBestOption(data['hotels']!,      tranche)!;
    final activite   = PlannerService.getBestOption(data['activites']!,   tranche)!;
    final restaurant = PlannerService.getBestOption(data['restaurants']!, tranche)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResultsSummary(
          city:        _selectedCity!,
          days:        _selectedDays,
          tranche:     tranche,
          totalEstime: _totalEstime,
          onEdit:      _reset,
        ),
        const SizedBox(height: 24),
        const Text(
          'Itineraire suggere',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),

        // Genere une carte par jour avec des activites et restaurants varies
        ...List.generate(_selectedDays, (i) {
          final activites   = PlannerService.getOptionsByTranche(data['activites']!,   tranche);
          final restaurants = PlannerService.getOptionsByTranche(data['restaurants']!, tranche);
          return DayCard(
            dayNumber:  i + 1,
            hotel:      hotel,
            activite:   activites[i % activites.length],
            restaurant: restaurants[i % restaurants.length],
          );
        }),

        const SizedBox(height: 24),
        const Text(
          'Recommandations',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),
        RecommendationCard(
          label:           'Hotel',
          item:            hotel,
          backgroundColor: const Color(0xFFE8F4FD),
          priceUnit:       'nuit',
        ),
        const SizedBox(height: 12),
        RecommendationCard(
          label:           'Activite',
          item:            activite,
          backgroundColor: const Color(0xFFEDF7ED),
          priceUnit:       'pers',
        ),
        const SizedBox(height: 12),
        RecommendationCard(
          label:           'Restaurant',
          item:            restaurant,
          backgroundColor: const Color(0xFFFFF3E0),
          priceUnit:       'pers',
        ),
      ],
    );
  }
}