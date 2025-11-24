import 'package:flutter/material.dart';
import 'package:imovie/data/movie_service.dart';
import 'package:imovie/widgets/movie_card.dart';
import 'package:imovie/widgets/movie_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 16),
          child: Text(
            'Find your Favorite movie!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        FutureBuilder(
          future: MovieService.getTrendingMovies(),
          builder: (context, snapshot) {
            final movies = snapshot.data ?? [];

            if (movies.isEmpty) {
              return SizedBox();
            }

            return Stack(
              children: [
                Image.network(
                  'https://image.tmdb.org/t/p/w500${movies[0].backdropPath}',
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movies[0].title!,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          movies[0].genres!.join(', '),
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        Padding(
          padding: EdgeInsets.only(left: 16, top: 16),
          child: Text(
            'Popular Movies',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        FutureBuilder(
          future: MovieService.getPopularMovies(),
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
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: Text(
            'Now Playing Movies',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        FutureBuilder(
          future: MovieService.getNowPlayingMovies(),
          builder: (context, snapshot) {
            final movies = snapshot.data ?? [];

            return ListView.builder(
              itemBuilder: (context, index) {
                final movie = movies[index];

                return MovieItem(movie: movie);
              },
              itemCount: movies.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
            );
          },
        ),
      ],
    );
  }
}
