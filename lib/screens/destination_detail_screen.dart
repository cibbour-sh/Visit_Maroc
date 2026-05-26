import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/weather_service.dart';
import 'package:provider/provider.dart';
import '../repositories/favoris_repository.dart';
import '../core/theme/app_theme.dart';

class DestinationDetailScreen extends StatefulWidget {
  final Map<String, dynamic> destination;
  const DestinationDetailScreen({super.key, required this.destination});

  @override
  State<DestinationDetailScreen> createState() => _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {

  Map<String, dynamic>? weatherData;
  bool loadingWeather = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    final city = widget.destination['nom'];
    final data = await WeatherService.getWeather(city);
    setState(() {
      weatherData = data;
      loadingWeather = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dest = widget.destination;
    final double lat = dest['lat'] ?? 31.6295;
    final double lng = dest['lng'] ?? -7.9811;

    return Scaffold(
        backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroImage(dest),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleSection(dest),
                  const SizedBox(height: 20),
                  _buildDescriptionSection(dest),
                  const SizedBox(height: 28),
                  _buildWeatherCard(),
                  const SizedBox(height: 28),
                  _buildMapSection(lat, lng, dest['nom']),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroImage(Map<String, dynamic> dest) {
    return Stack(
      children: [
        SizedBox(
          height: 300,
          width: double.infinity,
          child: Image.asset(
            dest['image'],
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: dest['couleur'],
              child: Center(
                child: Text(dest['emoji'], style: const TextStyle(fontSize: 80)),
              ),
            ),
          ),
        ),
        Container(
          height: 300,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withValues(alpha: 0.5)],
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
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
              ),
              child: const Icon(Icons.arrow_back, color: AppTheme.textDark),
            ),
          ),
        ),
        // Bouton favori en haut a droite
        Positioned(
          top: 44, right: 16,
          child: Consumer<FavorisRepository>(
            builder: (context, repository, _) {
              final isFavori = repository.isFavori(dest['nom']);
              return GestureDetector(
                onTap: () => repository.toggleFavori(dest),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
                  ),
                  child: Icon(
                    isFavori ? Icons.favorite : Icons.favorite_border,
                    color: isFavori ? Colors.red : AppTheme.textDark,
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          bottom: 16, left: 24,
          child: Text(
            dest['nom'],
            style: const TextStyle(
              fontSize: 30, fontWeight: FontWeight.w800, color: Colors.white,
              shadows: [Shadow(color: Colors.black45, blurRadius: 8)],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleSection(Map<String, dynamic> dest) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFEDF4EF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(dest['categorie'],
              style: const TextStyle(fontSize: 13, color: AppTheme.primary, fontWeight: FontWeight.w600)),
        ),
        Row(
          children: [
            const Icon(Icons.star, color: AppTheme.gold, size: 22),
            const SizedBox(width: 4),
            Text(dest['note'],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
          ],
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(Map<String, dynamic> dest) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('À propos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 10),
        Text(
          dest['longDescription'] ?? dest['description'],
          style: const TextStyle(fontSize: 14, color: AppTheme.textLight, height: 1.7),
        ),
      ],
    );
  }

  Widget _buildWeatherCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🌤️ Météo actuelle',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF2D5A3D), Color(0xFF4E8C6A)]),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Color(0x333D6B52), blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: loadingWeather
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : weatherData != null
              ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Text(
                    '${weatherData!['main']['temp'].round()}°C',
                    style: const TextStyle(
                        fontSize: 44, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  Text(
                    weatherData!['weather'][0]['description'],
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
              Column(
                children: [
                  _weatherInfo(Icons.water_drop, '${weatherData!['main']['humidity']}%', 'Humidité'),
                  const SizedBox(height: 14),
                  _weatherInfo(Icons.air, '${weatherData!['wind']['speed']} m/s', 'Vent'),
                ],
              ),
              Column(
                children: [
                  _weatherInfo(Icons.thermostat, '${weatherData!['main']['feels_like'].round()}°C', 'Ressenti'),
                  const SizedBox(height: 14),
                  _weatherInfo(Icons.cloud, '${weatherData!['clouds']['all']}%', 'Nuages'),
                ],
              ),
            ],
          )
              : const Center(
              child: Text('Météo indisponible',
                  style: TextStyle(color: Colors.white70))),
        ),
      ],
    );
  }

  Widget _weatherInfo(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
      ],
    );
  }

  Widget _buildMapSection(double lat, double lng, String nom) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('📍 Localisation',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 240,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(lat, lng),
                initialZoom: 12,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.gomaroc.app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(lat, lng),
                      width: 120,
                      height: 60,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(nom,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                          ),
                          const Icon(Icons.location_pin, color: AppTheme.primary),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}