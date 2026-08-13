import 'dart:convert';

class ContactModel {
  final String nom;
  final String postnom;
  final String numero;
  final String email;
  final String adresse;
  bool isFavorite;

  ContactModel({
    required this.nom,
    required this.postnom,
    required this.numero,
    required this.email,
    required this.adresse,
    required this.isFavorite,
  });

  Map<String, dynamic> toJson() => {
    'nom': nom,
    'postnom': postnom,
    'numero': numero,
    'email': email,
    'adresse': adresse,
    'isFavorite': isFavorite,
  };

  static ContactModel fromJson(Map<String, dynamic> json) => ContactModel(
    nom: json['nom'] as String? ?? '',
    postnom: json['postnom'] as String? ?? '',
    numero: json['numero'] as String? ?? '',
    email: json['email'] as String? ?? '',
    adresse: json['adresse'] as String? ?? '',
    isFavorite: json['isFavorite'] as bool? ?? false,
  );

  static List<ContactModel> listFromJson(String source) {
    final decoded = json.decode(source) as List<dynamic>;
    return decoded.map((e) => fromJson(e as Map<String, dynamic>)).toList();
  }

  static String listToJson(List<ContactModel> list) =>
      json.encode(list.map((e) => e.toJson()).toList());
}
