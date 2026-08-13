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
}

List<ContactModel> contacts = [
  ContactModel(
    nom: 'Cedro',
    postnom: 'Bisimwa',
    numero: '+243993743957',
    email: 'cebistmus@gmail.com',
    adresse: 'Bukavu',
    isFavorite: false,
  ),
  ContactModel(
    nom: 'Cello',
    postnom: 'Bisimwa',
    numero: '+243993743543',
    email: 'cebisimwas@gmail.com',
    adresse: 'Kigali',
    isFavorite: true,
  ),
  ContactModel(
    nom: 'Thierry',
    postnom: 'Tamare',
    numero: '+3993743957',
    email: 'tames@gmail.com',
    adresse: 'Paris',
    isFavorite: false,
  ),
  ContactModel(
    nom: 'Pedro',
    postnom: 'Ivano',
    numero: '+1993743957',
    email: 'pedromus@gmail.com',
    adresse: 'Mexique',
    isFavorite: true,
  ),
  ContactModel(
    nom: 'Rodrigo',
    postnom: 'Bisimwa',
    numero: '+243812343957',
    email: 'rodribius@gmail.com',
    adresse: 'Bukavu',
    isFavorite: true,
  ),
  ContactModel(
    nom: 'Cisirika',
    postnom: 'Nininahazwe',
    numero: '+243993345675',
    email: 'cegrand@gmail.com',
    adresse: 'Kinshasa',
    isFavorite: true,
  ),
  ContactModel(
    nom: 'Christian',
    postnom: 'Kamate',
    numero: '+243876543978',
    email: 'chriskamas@gmail.com',
    adresse: 'Goma',
    isFavorite: false,
  ),
  ContactModel(
    nom: 'Ishara',
    postnom: 'Ingwala',
    numero: '+243993743957',
    email: 'isharingwa@gmail.com',
    adresse: 'Kinshasa',
    isFavorite: false,
  ),
  ContactModel(
    nom: 'Bernadette',
    postnom: 'Nabintu',
    numero: '0998765456',
    email: 'nabiber@gmail.com',
    adresse: 'Mont Réal',
    isFavorite: true,
  ),
];
