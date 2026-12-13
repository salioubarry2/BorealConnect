class Cours {
  final int? id;
  final String nom;
  final String enseignant;
  final String horaire;
  final String sujet;

  Cours({
    this.id,
    required this.nom,
    required this.enseignant,
    required this.horaire,
    required this.sujet,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'enseignant': enseignant,
      'horaire': horaire,
      'sujet': sujet,
    };
  }

  factory Cours.fromMap(Map<String, dynamic> map) {
    return Cours(
      id: map['id'],
      nom: map['nom'],
      enseignant: map['enseignant'],
      horaire: map['horaire'],
      sujet: map['sujet'],
    );
  }
}