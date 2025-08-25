import 'dart:async';

import 'package:country_lists/bloc/country_event.dart';
import 'package:country_lists/bloc/country_state.dart';
import 'package:country_lists/repository/country_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository _countryRepository;

   CountryBloc({required CountryRepository repo}):_countryRepository = repo,
      super(CountryInitial()){
    on<FetchCountries> (_fetchCountries);
  }

  FutureOr<void> _fetchCountries(CountryEvent event, Emitter<CountryState> emit)async {
    emit(CountryLoading());
    try{
      final countries=await _countryRepository.getCountries();
      emit(CountrySuccess(countries));
    }catch(e){
      emit(CountryError(e.toString()));
    }
  }
}
