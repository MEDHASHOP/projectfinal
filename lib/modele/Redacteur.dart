//lib/modele/redacteur.dart

class redacteur {
  int? id;
  String nom;
  String prenom;
  String email;

  // Constructeur avec ID (pour les objets venant de la BDD)
  redacteur.avecId({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
  });

  // Constructeur sans ID (pour les nouveaux objets)
  redacteur.sansId({
    required this.nom,
    required this.prenom,
    required this.email,
  }) : id = null;

  // Convertir l'objet en Map (pour l'insertion ou la mise à jour en BDD)
  Map<String, dynamic> toMap() {
    return {'id': id, 'nom': nom, 'prenom': prenom, 'email': email};
  }

  // ⬅️ Tu ajoutes CETTE méthode ici ⬅️
  factory redacteur.fromMap(Map<String, dynamic> map) {
    return redacteur.avecId(
      id: map['id'],
      nom: map['nom'],
      prenom: map['prenom'],
      email: map['email'],
    );
  }

  @override
  String toString() {
    return 'Redacteur{id: $id, nom: $nom, prenom: $prenom, email: $email}';
  }
}
