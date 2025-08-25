import 'package:equatable/equatable.dart';

class Country extends Equatable {
  final int id;
  final String name;
  final String capital;
  final String shortDesc;
  final String flag;

  const Country({
    required this.id,
    required this.name,
    required this.capital,
    required this.shortDesc,
    required this.flag,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'],
      name: json['name'],
      capital: json['capital'],
      shortDesc: json['short_description'],
      flag: json['flag'],
    );
  }

  @override
  List<Object?> get props => [id, name, capital, shortDesc, flag];
}
