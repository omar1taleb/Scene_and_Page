import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MovieService {
  final String apiKey =dotenv.env['API_KEY'] ?? "";

  Future<List<Movie>> fetchMovies() async {
    final url = Uri.parse(
      "https://api.themoviedb.org/3/movie/popular?api_key=$apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List results = data['results'];

      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }
}
