import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../services/destinationService.dart';
import '../repositories/home_repository.dart';
import '../widgets/home/home_header.dart';
import '../widgets/home/featured_card.dart';
import '../widgets/home/hotel_card.dart';
import '../widgets/home/activite_card.dart';
import '../widgets/home/monument_card.dart';
import '../widgets/home/section_title.dart';
import '../widgets/home/search_results.dart';
import 'item_detail_screen.dart';
import 'destination_detail_screen.dart';

class HomeContentScreen extends StatefulWidget {
  const HomeContentScreen({super.key});

  @override
  State<HomeContentScreen> createState() => _HomeContentScreenState();
}

class _HomeContentScreenState extends State<HomeContentScreen> {

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Donnees chargees depuis HomeRepository au lieu d'etre definies ici
  final List<Map<String, dynamic>> featured   = HomeRepository.getFeatured();
  final List<Map<String, dynamic>> hotels     = HomeRepository.getHotels();
  final List<Map<String, dynamic>> activites  = HomeRepository.getActivites();
  final List<Map<String, dynamic>> monuments  = HomeRepository.getMonuments();

  // Liste de toutes les destinations chargees depuis le service
  final List<Map<String, dynamic>> _allDestinations =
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

  // Getter qui retourne les destinations filtrees selon la recherche en cours
  List<Map<String, dynamic>> get _searchResults {
    if (_searchQuery.isEmpty) return [];
    final query = _searchQuery.toLowerCase();
    return _allDestinations.where((d) =>
    d['nom'].toLowerCase().contains(query) ||
        d['description'].toLowerCase().contains(query) ||
        d['categorie'].toLowerCase().contains(query)).toList();
  }

  // Vide le champ de recherche et masque l'overlay des resultats
  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        // PopScope intercepte le bouton retour du systeme.
        // Si une recherche est active, il bloque le retour et vide la recherche.
        // Sinon, il laisse Flutter effectuer le retour normalement.
        child: PopScope(
          canPop: _searchQuery.isEmpty,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop && _searchQuery.isNotEmpty) {
              _clearSearch();
            }
          },
          // Stack permet de superposer l'overlay de recherche
          // par dessus le contenu principal de la page
          child: Stack(
            children: [
              // Contenu principal scrollable de la page d'accueil
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Widget en-tete qui contient la barre de recherche
                    HomeHeader(
                      searchController: _searchController,
                      searchQuery: _searchQuery,
                      onSearchChanged: (v) => setState(() => _searchQuery = v),
                      onSearchCleared: _clearSearch,
                    ),

                    const Padding(
                      padding: EdgeInsets.fromLTRB(24, 24, 24, 12),
                      child: Text('Destinations populaires',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textDark)),
                    ),

                    // Liste horizontale des destinations populaires
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: featured.length,
                        itemBuilder: (context, index) => FeaturedCard(
                          item: featured[index],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DestinationDetailScreen(
                                  destination: featured[index]),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Liste horizontale des hotels
                    const SectionTitle(title: 'Top Hotels', action: 'Voir tout'),
                    SizedBox(
                      height: 210,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: hotels.length,
                        itemBuilder: (context, index) => HotelCard(
                          hotel: hotels[index],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ItemDetailScreen(
                                  item: hotels[index], type: 'hotel'),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Liste horizontale des activites
                    const SectionTitle(title: 'Activites', action: 'Voir tout'),
                    SizedBox(
                      height: 130,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: activites.length,
                        itemBuilder: (context, index) => ActiviteCard(
                          activite: activites[index],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ItemDetailScreen(
                                  item: activites[index], type: 'activite'),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Liste horizontale des monuments
                    const SectionTitle(title: 'Monuments', action: 'Voir tout'),
                    SizedBox(
                      height: 150,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: monuments.length,
                        itemBuilder: (context, index) => MonumentCard(
                          monument: monuments[index],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ItemDetailScreen(
                                  item: monuments[index], type: 'monument'),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              // Fond semi-transparent qui ferme la recherche si on tape en dehors
              if (_searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: _clearSearch,
                  child: Container(color: Colors.black.withOpacity(0.01)),
                ),

              // Overlay des resultats de recherche, visible uniquement
              // quand _searchQuery n'est pas vide
              if (_searchQuery.isNotEmpty)
                SearchResults(
                  results: _searchResults,
                  searchQuery: _searchQuery,
                  onDestinationTap: (dest) {
                    _clearSearch();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DestinationDetailScreen(destination: dest),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}