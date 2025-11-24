import 'package:imovie/data/genre.dart';

class Movie {
  final int? id;
  final String? backdropPath;
  final List<String>? genres;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final double? voteAverage;

  const Movie({
    this.id,
    this.backdropPath,
    this.genres,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.voteAverage,
  });

  factory Movie.fromJson(Map<String, dynamic> data) {
    final genres = (data['genre_ids'] as List).map((e) {
      return Genre.genres.firstWhere((element) => element.id == e).name;
    }).toList();

    return Movie(
      id: data['id'],
      backdropPath: data['backdrop_path'],
      genres: genres,
      posterPath: data['poster_path'],
      releaseDate: data['release_date'],
      title: data['title'],
      voteAverage: data['vote_average'].toDouble(),
    );
  }
}
