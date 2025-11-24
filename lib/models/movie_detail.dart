class MovieDetail {
  final int? id;
  final String? backdropPath;
  final List<String>? genres;
  final String? overview;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final double? voteAverage;

  const MovieDetail({
    this.id,
    this.backdropPath,
    this.genres,
    this.overview,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.voteAverage,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> data) {
    final genres = (data['genres'] as List)
        .map((genre) => genre['name'] as String)
        .toList();

    return MovieDetail(
      id: data['id'],
      backdropPath: data['backdrop_path'],
      genres: genres,
      overview: data['overview'],
      posterPath: data['poster_path'],
      title: data['title'],
      voteAverage: data['vote_average'].toDouble(),
    );
  }
}
