class Cheltuiala {
  String descriere;
  double suma;
  String categorie;
  DateTime data;

  Cheltuiala({
    required this.descriere,
    required this.suma,
    required this.categorie,
    DateTime? data,
  }) : data = data ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'descriere': descriere,
    'suma': suma,
    'categorie': categorie,
    'data': data.toIso8601String(),
  };

  factory Cheltuiala.fromJson(Map<String, dynamic> json) => Cheltuiala(
    descriere: json['descriere'],
    suma: json['suma'],
    categorie: json['categorie'],
    data: DateTime.parse(json['data']),
  );
}