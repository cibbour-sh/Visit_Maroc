import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/location_service.dart';

// Header principal avec image de fond fixe et overlay dégradé
class HomeHeader extends StatefulWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchCleared;

  const HomeHeader({
    super.key,
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onSearchCleared,
  });

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  String? _currentCity;
  bool _isLoadingLocation = false;

  @override
  void initState() {
    super.initState();
    _loadCity();
  }

  // Charge la ville en arrière-plan sans bloquer l'interface
  Future<void> _loadCity() async {
    setState(() => _isLoadingLocation = true);
    final String? city = await LocationService.getCurrentCity();
    if (mounted) {
      setState(() {
        _currentCity = city;
        _isLoadingLocation = false;
      });
    }
  }

  // Affiche la ville détectée, un spinner ou rien selon l'état
  Widget _buildLocationRow() {
    if (_isLoadingLocation) {
      return const Row(
        children: [
          SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(
              color: Colors.white60,
              strokeWidth: 2,
            ),
          ),
          SizedBox(width: 6),
          Text(
            'Localisation...',
            style: TextStyle(fontSize: 13, color: Colors.white70),
          ),
        ],
      );
    }

    if (_currentCity != null) {
      return Row(
        children: [
          const Icon(Icons.location_on, color: Colors.white70, size: 14),
          const SizedBox(width: 4),
          Text(
            '$_currentCity, Maroc',
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(32),
        bottomRight: Radius.circular(32),
      ),
      child: SizedBox(
        height: 220,
        child: Stack(
          fit: StackFit.expand,
          children: [

            // Couche 1 — image de fond fixe
            Image.asset(
              'assets/images/Marrakech.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF2D5A3D),
              ),
            ),

            // Couche 2 — overlay dégradé pour lisibilité du texte
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x881A3D2B),
                    Color(0xCC2D5A3D),
                  ],
                ),
              ),
            ),

            // Couche 3 — contenu du header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 52, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Ligne supérieure : salutation + bouton localisation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Salutation, titre, ville
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Salutation selon l'heure
                          Text(
                            LocationService.getGreeting(),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Titre principal
                          const Text(
                            'Où voyagez-vous ?',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // Ville détectée automatiquement
                          _buildLocationRow(),
                        ],
                      ),

                      // Bouton localisation — recharge au clic
                      GestureDetector(
                        onTap: _loadCity,
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white38),
                          ),
                          child: _isLoadingLocation
                              ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                              : const Icon(
                            Icons.location_on_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Barre de recherche en bas du header
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x20000000),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: widget.searchController,
                      onChanged: widget.onSearchChanged,
                      decoration: InputDecoration(
                        hintText: 'Rechercher une destination...',
                        hintStyle: const TextStyle(
                          color: AppTheme.textLight,
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppTheme.textLight,
                        ),
                        suffixIcon: widget.searchQuery.isNotEmpty
                            ? GestureDetector(
                          onTap: widget.onSearchCleared,
                          child: const Icon(
                            Icons.close_rounded,
                            color: AppTheme.textLight,
                            size: 20,
                          ),
                        )
                            : null,
                        border: InputBorder.none,
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}