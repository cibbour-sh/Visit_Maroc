import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visit_maroc/repositories/favoris_repository.dart';
import 'destination_detail_screen.dart';
import '../core/theme/app_theme.dart';

class FavorisScreen extends StatelessWidget {
  const FavorisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildFavorisList(context)),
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('❤️ Favoris', style: TextStyle(fontSize: 14, color: Colors.white70)),
          SizedBox(height: 4),
          Text('Mes destinations',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 4),
          Text('Vos coups de cœur sauvegardés',
              style: TextStyle(fontSize: 13, color: Colors.white60)),
        ],
      ),
    );
  }

  Widget _buildFavorisList(BuildContext context) {
    // Ecoute les changements du provider pour reconstruire
    // la liste automatiquement a chaque ajout ou suppression
    final favoris = context.watch<FavorisRepository>().favoris;

    if (favoris.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🏙️', style: TextStyle(fontSize: 48)),
            SizedBox(height: 16),
            Text('Aucun favori pour le moment',
                style: TextStyle(fontSize: 15, color: AppTheme.textLight)),
            SizedBox(height: 8),
            Text('Explorez et ajoutez vos destinations',
                style: TextStyle(fontSize: 13, color: AppTheme.textLight)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      itemCount: favoris.length,
      itemBuilder: (context, index) {
        final fav = favoris[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DestinationDetailScreen(destination: fav),
            ),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                  child: Image.asset(
                    fav['image'],
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 120,
                      height: 120,
                      color: fav['couleur'],
                      child: Center(
                        child: Text(fav['emoji'], style: const TextStyle(fontSize: 40)),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(fav['nom'],
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                            // Bouton supprimer le favori directement depuis la liste
                            GestureDetector(
                              onTap: () => context.read<FavorisRepository>().toggleFavori(fav),
                              child: const Icon(Icons.favorite, color: Colors.red, size: 20),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(fav['description'],
                            style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star, color: AppTheme.gold, size: 14),
                            const SizedBox(width: 4),
                            Text(fav['note'],
                                style: const TextStyle(
                                    fontSize: 12, color: AppTheme.textLight, fontWeight: FontWeight.w600)),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEDF4EF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(fav['categorie'],
                                  style: const TextStyle(
                                      fontSize: 11, color: AppTheme.primary, fontWeight: FontWeight.w500)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}