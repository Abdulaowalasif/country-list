import 'package:country_lists/models/country_model.dart';
import 'package:equatable/equatable.dart';

abstract class CountryState extends Equatable {
  const CountryState();
}

class CountryInitial extends CountryState {
  @override
  List<Object?> get props => [];
}

class CountryLoading extends CountryState {
  @override
  List<Object?> get props => [];
}

class CountrySuccess extends CountryState {
  final List<Country> countries;

  const CountrySuccess(this.countries);

  @override
  List<Object?> get props => [countries];
}

class CountryError extends CountryState {
  final String error;

  const CountryError(this.error);

  @override
  List<Object?> get props => [error];
}
