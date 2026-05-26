import 'package:flutter/material.dart';
import '../services/destinationService.dart';
import 'destination_detail_screen.dart';
import '../core/theme/app_theme.dart';

class ExplorerScreen extends StatefulWidget {
  const ExplorerScreen({super.key});

  @override
  State<ExplorerScreen> createState() => _ExplorerScreenState();
}

class _ExplorerScreenState extends State<ExplorerScreen> {

  String _selectedFilter = 'Tout';
  final List<String> filters = ['Tout', 'Plage', 'Montagne', 'Culture', 'Désert'];

  final List<Map<String, dynamic>> destinations =
  DestinationService.getAll().map((d) => {
    'nom': d.nom,
    'description': d.description,
    'longDescription': d.longDescription,
    'categorie': d.categorie,
    'emoji': d.emoji,
    'image': d.image,
    'note': d.note.toString(),
    'lat': d.lat,
    'lng': d.lng,
    'couleur': const Color(0xFFE8D5C4),
  }).toList();

  List<Map<String, dynamic>> get filteredDestinations {
    if (_selectedFilter == 'Tout') return destinations;
    return destinations.where((d) => d['categorie'] == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildFilters(),
            Expanded(child: _buildDestinationsList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
            colors: [AppTheme.gradientStart, AppTheme.gradientMiddle, AppTheme.gradientEnd],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('🔍 Explorer', style: TextStyle(fontSize: 14, color: Colors.white70)),
          SizedBox(height: 4),
          Text('Découvrez le Maroc',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 4),
          Text('Trouvez votre prochaine aventure',
              style: TextStyle(fontSize: 13, color: Colors.white60)),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 0, 8),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: filters.length,
          itemBuilder: (context, index) {
            final filter = filters[index];
            final isSelected = _selectedFilter == filter;
            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = filter),
              child: Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0D000000), blurRadius: 8, offset: Offset(0, 2)),
                  ],
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textLight,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDestinationsList() {
    final list = filteredDestinations;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final dest = list[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DestinationDetailScreen(destination: dest),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 4)),
              ],
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                    child: Image.asset(
                      dest['image'],
                      width: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        color: dest['couleur'],
                        child: Center(
                          child: Text(dest['emoji'], style: const TextStyle(fontSize: 40)),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(dest['nom'],
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: AppTheme.gold, size: 14),
                                  const SizedBox(width: 2),
                                  Text(dest['note'],
                                      style: const TextStyle(
                                          fontSize: 12, color: AppTheme.textDark, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(dest['description'],
                              style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDF4EF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(dest['categorie'],
                                style: const TextStyle(
                                    fontSize: 11, color: AppTheme.primary, fontWeight: FontWeight.w500)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}