class Travail {
  final int? id;
  final String titre;
  final String consignes;
  final String dateLimite;
  final String statut;
  final int coursId;

  Travail({
    this.id,
    required this.titre,
    required this.consignes,
    required this.dateLimite,
    required this.statut,
    required this.coursId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'consignes': consignes,
      'dateLimite': dateLimite,
      'statut': statut,
      'coursId': coursId,
    };
  }

  factory Travail.fromMap(Map<String, dynamic> map) {
    return Travail(
      id: map['id'],
      titre: map['titre'],
      consignes: map['consignes'],
      dateLimite: map['dateLimite'],
      statut: map['statut'],
      coursId: map['coursId'],
    );
  }
}