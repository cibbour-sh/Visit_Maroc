import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_theme.dart';
// Écran de détail pour les hôtels, activités et monuments
class ItemDetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;
  final String type; // 'hotel', 'activite', 'monument'

  const ItemDetailScreen({super.key, required this.item, required this.type});

  // Ouvre le lien externe selon le type de l'élément
  Future<void> _openExternalLink() async {
    String url;
    if (type == 'hotel') {
      url = 'https://www.booking.com/search.html?ss=${Uri.encodeComponent(item['nom'])}';
    } else if (type == 'activite') {
      url = 'https://www.viator.com/searchResults/all?text=${Uri.encodeComponent(item['nom'])}';
    } else {
      url = 'https://www.google.com/search?q=${Uri.encodeComponent(item['nom'])}+Maroc';
    }
    final uri = Uri.parse(url);
    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      // Si le lien ne s'ouvre pas, essaye en mode navigateur interne
      await launchUrl(
        uri,
        mode: LaunchMode.inAppWebView,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfo(),
                  const SizedBox(height: 24),
                  _buildDetails(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 280,
          width: double.infinity,
          child: Image.asset(
            item['image'] ?? '',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: const Color(0xFFE8D5C4),
              child: Center(
                child: Text(item['emoji'] ?? '🏨',
                    style: const TextStyle(fontSize: 80)),
              ),
            ),
          ),
        ),
        Container(
          height: 280,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.6)
              ],
            ),
          ),
        ),
        Positioned(
          top: 44, left: 16,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: AppTheme.textDark),
            ),
          ),
        ),
        Positioned(
          bottom: 16, left: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item['nom'] ?? '',
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black45, blurRadius: 8)])),
              if (item['ville'] != null)
                Text(item['ville'],
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Badge type
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFEDF4EF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            item['categorie'] ?? item['type'] ?? type,
            style: const TextStyle(
                fontSize: 13,
                color: AppTheme.primary,
                fontWeight: FontWeight.w600),
          ),
        ),
        // Étoiles ou note
        if (item['stars'] != null)
          Row(
            children: List.generate(
              item['stars'] as int,
                  (_) => const Icon(Icons.star, color: AppTheme.gold, size: 18),
            ),
          )
        else if (item['note'] != null)
          Row(
            children: [
              const Icon(Icons.star, color: AppTheme.gold, size: 22),
              const SizedBox(width: 4),
              Text('${item['note']}',
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textDark)),
            ],
          ),
      ],
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Informations',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textDark)),
        const SizedBox(height: 16),

        // Disponibilité pour les hôtels
        if (item['disponible'] != null)
          _infoRow(
            Icons.check_circle,
            item['disponible'] ? 'Disponible' : 'Complet',
            item['disponible'] ? Colors.green : Colors.red,
          ),

        // Ville
        if (item['ville'] != null)
          _infoRow(Icons.location_on, item['ville'], AppTheme.primary),

        // Type d'activité
        if (item['type'] != null)
          _infoRow(Icons.category, item['type'], AppTheme.primary),

        // Catégorie
        if (item['categorie'] != null)
          _infoRow(Icons.label, item['categorie'], AppTheme.primary),

        const SizedBox(height: 24),

        // Bouton qui ouvre un lien externe
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _openExternalLink,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: Text(
              type == 'hotel'
                  ? '🏨 Réserver cet hôtel'
                  : type == 'activite'
                  ? '🎯 Réserver cette activité'
                  : type == 'monument'
                  ? '🏛️ Planifier la visite'
                  : '✨ En savoir plus',
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Text(text,
              style: const TextStyle(
                  fontSize: 15,
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}