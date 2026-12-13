class Etudiant {
  final int? id;
  final String nom;
  final String courriel;
  final String programme;

  Etudiant({
    this.id,
    required this.nom,
    required this.courriel,
    required this.programme,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'courriel': courriel,
      'programme': programme,
    };
  }

  factory Etudiant.fromMap(Map<String, dynamic> map) {
    return Etudiant(
      id: map['id'],
      nom: map['nom'],
      courriel: map['courriel'],
      programme: map['programme'],
    );
  }
}