import 'dart:convert';
import 'package:quote_generator/Domain/entity/quote_entity.dart';
import 'package:quote_generator/Data/model/quote_model.dart';
import 'package:http/http.dart' as http;


class QuoteRemoteSource {
  Future<Quote> fetchQuotes() async {
    try {
      final url = Uri.https('quotes15.p.rapidapi.com',
        '/quotes/random/',
        {'language_code': 'en'},
      );
      final response = await http.get(
        url,
        headers: {
          'x-rapidapi-host': 'quotes15.p.rapidapi.com',
          'x-rapidapi-key': '3c5ca5a2f6msh55a09089b734b99p1a5d25jsn27c37be65d01',
        }
      );
      if (response.statusCode == 200) {
        print(response.body);
        final Map<String, dynamic> data = json.decode(response.body);//convert the json data to a map
        return Quote.fromJson(data); //return the quote object from the map which is the json data
      } else {
        throw Exception('Failed to load quote. Status code: ${response.statusCode}');
      }

    }
    on Exception catch(e) {
      throw Exception('Error fetching Quote: $e');
    }
  }

}