class Destination {
  final String nom;
  final String description;
  final String longDescription;
  final String categorie;
  final String emoji;
  final String image;
  final double note;
  final double lat;
  final double lng;

  const Destination({
    required this.nom,
    required this.description,
    required this.longDescription,
    required this.categorie,
    required this.emoji,
    required this.image,
    required this.note,
    required this.lat,
    required this.lng,
  });

  // Pour faciliter la conversion Firebase plus tard
  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      nom:             map['nom']             ?? '',
      description:     map['description']     ?? '',
      longDescription: map['longDescription'] ?? '',
      categorie:       map['categorie']       ?? '',
      emoji:           map['emoji']           ?? '',
      image:           map['image']           ?? '',
      note:            (map['note'] as num?)?.toDouble() ?? 0.0,
      lat:             (map['lat']  as num?)?.toDouble() ?? 0.0,
      lng:             (map['lng']  as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nom':             nom,
      'description':     description,
      'longDescription': longDescription,
      'categorie':       categorie,
      'emoji':           emoji,
      'image':           image,
      'note':            note,
      'lat':             lat,
      'lng':             lng,
    };
  }
}