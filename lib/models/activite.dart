class Activite {
  final String  nom;
  final String  description;
  final String  categorie;
  final String  emoji;
  final String  image;
  final double  note;
  final double  lat;
  final double  lng;

  const Activite({
    required this.nom,
    required this.description,
    required this.categorie,
    required this.emoji,
    required this.image,
    required this.note,
    required this.lat,
    required this.lng,
  });

  // ✅ Pour Firebase plus tard — même structure que Destination
  factory Activite.fromMap(Map<String, dynamic> map) {
    return Activite(
      nom:         map['nom']         ?? '',
      description: map['description'] ?? '',
      categorie:   map['categorie']   ?? '',
      emoji:       map['emoji']       ?? '',
      image:       map['image']       ?? '',
      note:        (map['note'] as num?)?.toDouble() ?? 0.0,
      lat:         (map['lat']  as num?)?.toDouble() ?? 0.0,
      lng:         (map['lng']  as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nom':         nom,
      'description': description,
      'categorie':   categorie,
      'emoji':       emoji,
      'image':       image,
      'note':        note,
      'lat':         lat,
      'lng':         lng,
    };
  }
}