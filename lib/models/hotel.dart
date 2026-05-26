class Hotel {
  final String nom;
  final int prix;
  final double note;
  final String tranche;
  final String emoji;

  const Hotel({
    required this.nom,
    required this.prix,
    required this.note,
    required this.tranche,
    required this.emoji,
  });

  factory Hotel.fromMap(Map<String, dynamic> map) {
    return Hotel(
      nom:     map['nom']     ?? '',
      prix:    map['prix']    ?? 0,
      note:    (map['note'] as num?)?.toDouble() ?? 0.0,
      tranche: map['tranche'] ?? '',
      emoji:   map['emoji']   ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nom':     nom,
      'prix':    prix,
      'note':    note,
      'tranche': tranche,
      'emoji':   emoji,
    };
  }
}