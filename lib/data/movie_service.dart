import 'dart:convert';

import 'package:imovie/models/movie.dart';
import 'package:http/http.dart' as http;
import 'package:imovie/models/movie_detail.dart';

class MovieService {
  static final BASE_URL = 'https://api.themoviedb.org/3';
  static final API_KEY = 'd0ec605c6e9b6846680fb77fbcb21445';

  static Future<MovieDetail> getMovieDetail(int movieId) async {
    final url = Uri.parse('$BASE_URL/movie/$movieId?api_key=$API_KEY');
    final response = await http.get(url);
    final results = jsonDecode(response.body);

    return MovieDetail.fromJson(results as Map<String, dynamic>);
  }

  static Future<List<Movie>> getPopularMovies() async {
    final url = Uri.parse('$BASE_URL/movie/popular?api_key=$API_KEY');
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Movie>> getMoviesByGenre(int genreId) async {
    final url = Uri.parse(
      '$BASE_URL/discover/movie?with_genres=$genreId&api_key=$API_KEY',
    );
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Movie>> getNowPlayingMovies() async {
    final url = Uri.parse('$BASE_URL/movie/now_playing?api_key=$API_KEY');
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Movie>> getSimilarMovies(int movieId) async {
    final url = Uri.parse('$BASE_URL/movie/$movieId/similar?api_key=$API_KEY');
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Movie>> getTrendingMovies() async {
    final url = Uri.parse('$BASE_URL/trending/movie/day?api_key=$API_KEY');
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Movie>> searchMovies(String query) async {
    final url = Uri.parse(
      '$BASE_URL/search/movie?query=$query&api_key=$API_KEY',
    );
    final response = await http.get(url);
    final results = (jsonDecode(response.body)['results'] as List? ?? []);

    return results
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
