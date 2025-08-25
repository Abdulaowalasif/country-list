import 'dart:convert';

import 'package:country_lists/models/country_model.dart';
import 'package:http/http.dart' as http;

class CountryRepository {
  final _baseUrl = "https://countrylist.teamrabbil.com/api/";
  final _country = "country-list";

  Future<List<Country>> getCountries() async {
    try {
      final url = Uri.parse("$_baseUrl$_country");
      final response = await http.get(
        url,
        headers: {'Content-Type': "application/json"},
      );

      if (response.statusCode == 200) {
        List<dynamic> json = jsonDecode(response.body);
        return json.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception("Country loading failed... ");
      }
    } catch (e) {
      throw Exception("Country loading failed : $e");
    }
  }
}
