import 'package:country_lists/bloc/country_bloc.dart';
import 'package:country_lists/bloc/country_event.dart';
import 'package:country_lists/bloc/country_state.dart';
import 'package:country_lists/repository/country_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryListsScreen extends StatelessWidget {
  const CountryListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CountryBloc(repo: CountryRepository())..add(FetchCountries()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Country"),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: () async =>
              context.read<CountryBloc>().add(FetchCountries()),
          child: BlocBuilder<CountryBloc, CountryState>(
            builder: (context, state) {
              if (state is CountryLoading) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is CountryError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(child: Text(state.error)),
                    ElevatedButton(
                      onPressed: () async {
                        context.read<CountryBloc>().add(FetchCountries());
                      },
                      child: Text("Retry"),
                    ),
                  ],
                );
              }
              if (state is CountrySuccess) {
                final data = state.countries;
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) => ListTile(
                    title: Text(data[index].name),
                    subtitle: Text(data[index].capital),
                    leading: Image.network(data[index].flag),
                  ),
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
