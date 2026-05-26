import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

/// Service responsable de la localisation de l'utilisateur.
/// Encapsule toute la logique GPS pour que les widgets
/// n'aient pas à connaitre les détails d'implémentation.
class LocationService {

  /// Retourne le nom de la ville actuelle de l'utilisateur.
  /// Retourne null si la permission est refusée ou une erreur survient.
  static Future<String?> getCurrentCity() async {
    try {
      // Vérifie si le service GPS est activé sur l'appareil
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      // Vérifie et demande la permission de localisation
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }

      // Permission refusée définitivement — on ne peut pas demander à nouveau
      if (permission == LocationPermission.deniedForever) return null;

      // Récupère la position GPS actuelle
      // Par ceci
      final Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );

      // Convertit les coordonnées GPS en nom de ville lisible
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isEmpty) return null;

      // Retourne la ville ou la sous-localité si disponible
      final Placemark place = placemarks.first;
      return place.locality ?? place.subLocality ?? place.administrativeArea;

    } catch (e) {
      // En cas d'erreur (réseau, GPS indisponible...) on retourne null
      return null;
    }
  }

  /// Retourne un message de salutation selon l'heure actuelle.
  static String getGreeting() {
    final int hour = DateTime.now().hour;
    if (hour < 6)  return 'Bonne nuit';
    if (hour < 12) return 'Bonjour';
    if (hour < 18) return 'Bon après-midi';
    return 'Bonsoir';
  }
}