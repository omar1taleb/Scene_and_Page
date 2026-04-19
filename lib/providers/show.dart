import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MovieProvider with ChangeNotifier {
  List<Movie> movies = [];
  bool isLoading = false;
  final String apiKey =dotenv.env['API_KEY'] ?? "";

  Future<void> fetchMovies() async {
    isLoading = true; // ابدأ التحميل
    notifyListeners();
    try {
      final response = await http.get(
        Uri.parse(
          'https://api.themoviedb.org/3/movie/popular?api_key=$apiKey',
        ),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> results = data['results'];
        movies = results.map((json) => Movie.fromJson(json)).toList();
        isLoading = false;
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
        throw Exception('Failed to load movies');
      }
    } catch (e) {
     isLoading = false;
      notifyListeners();
      print("Error: $e");
    }
  }
}
