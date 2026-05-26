import 'package:flutter/material.dart';
import 'home_content_screen.dart';
import 'explorer_screen.dart';
import 'favoris_screen.dart';
import 'planner_screen.dart';
import 'profil_screen.dart';
import '../core/theme/app_theme.dart';

// Écran principal qui gère la navigation entre tous les onglets
// La barre de navigation est définie ici une seule fois
// et reste visible sur tous les écrans
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Index de l'onglet actif
  int _selectedIndex = 0;

  // Liste des écrans correspondant à chaque onglet
  // IndexedStack garde tous les écrans en mémoire
  // donc l'état est conservé quand on change d'onglet
  final List<Widget> _screens = [
    HomeContentScreen(),
    ExplorerScreen(),
    PlannerScreen(),
    FavorisScreen(),
    ProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack affiche l'écran actif selon _selectedIndex
      // sans recréer les écrans à chaque changement d'onglet
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // Barre de navigation commune à tous les écrans
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Color(0x12000000),
              blurRadius: 20,
              offset: Offset(0, -5))
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        elevation: 0,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textLight,
        selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Accueil'),
          BottomNavigationBarItem(
              icon: Icon(Icons.explore_rounded), label: 'Explorer'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map_rounded), label: 'Planifier'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_rounded), label: 'Favoris'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'Profil'),
        ],
      ),
    );
  }
}