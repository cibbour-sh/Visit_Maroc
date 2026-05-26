import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class SearchResults extends StatelessWidget {
  final List<Map<String, dynamic>> results;
  final String searchQuery;
  final Function(Map<String, dynamic>) onDestinationTap;

  const SearchResults({
    super.key,
    required this.results,
    required this.searchQuery,
    required this.onDestinationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 148, left: 0, right: 0, bottom: 0,
      child: Container(
        color: AppTheme.background,
        child: results.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('😕',
                  style: TextStyle(fontSize: 48)),
              const SizedBox(height: 12),
              Text('Aucun résultat pour "$searchQuery"',
                  style: const TextStyle(
                      fontSize: 15, color: AppTheme.textLight)),
            ],
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final dest = results[index];
            return GestureDetector(
              onTap: () => onDestinationTap(dest),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x0D000000),
                        blurRadius: 8,
                        offset: Offset(0, 3)),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        dest['image'],
                        width: 60, height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 60, height: 60,
                          color: dest['couleur'],
                          child: Center(
                              child: Text(dest['emoji'],
                                  style: const TextStyle(
                                      fontSize: 28))),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(dest['nom'],
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textDark)),
                          const SizedBox(height: 2),
                          Text(dest['description'],
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textLight)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDF4EF),
                              borderRadius:
                              BorderRadius.circular(8),
                            ),
                            child: Text(dest['categorie'],
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.primary,
                                    fontWeight:
                                    FontWeight.w500)),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 14, color: AppTheme.textLight),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}