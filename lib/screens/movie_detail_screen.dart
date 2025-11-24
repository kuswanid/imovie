import 'package:flutter/material.dart';
import 'package:imovie/data/movie_service.dart';
import 'package:imovie/widgets/movie_card.dart';

class MovieDetailScreen extends StatelessWidget {
  const MovieDetailScreen({super.key, required this.movieId});

  final int movieId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          FutureBuilder(
            future: MovieService.getMovieDetail(movieId),
            builder: (context, snapshot) {
              final movie = snapshot.data;
              print(movie);

              if (movie != null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      'https://image.tmdb.org/t/p/w500${movie.backdropPath}',
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text(
                        movie.title!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text(
                        movie.genres!.join(', '),
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 16,
                        top: 16,
                        right: 16,
                      ),
                      child: Text(
                        movie.overview!,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                );
              } else {
                return SizedBox();
              }
            },
          ),
          Padding(
            padding: EdgeInsets.only(left: 16, top: 16),
            child: Text(
              'Similar Movies',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          FutureBuilder(
            future: MovieService.getSimilarMovies(movieId),
            builder: (context, snapshot) {
              final movies = snapshot.data ?? [];

              return SizedBox(
                height: 275,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final movie = movies[index];

                    return MovieCard(movie: movie);
                  },
                  itemCount: movies.length,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
