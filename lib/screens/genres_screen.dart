import 'package:flutter/material.dart';
import 'package:imovie/data/genre.dart';
import 'package:imovie/data/movie_service.dart';
import 'package:imovie/models/movie.dart';
import 'package:imovie/widgets/movie_card.dart';

class GenresScreen extends StatefulWidget {
  const GenresScreen({super.key});

  @override
  State<GenresScreen> createState() => _GenresScreenState();
}

class _GenresScreenState extends State<GenresScreen> {
  int selectedGenre = 28;
  late Future<List<Movie>> movies;

  @override
  void initState() {
    super.initState();
    movies = MovieService.getMoviesByGenre(selectedGenre);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 32,
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedGenre = Genre.genres[index].id;
                          movies = MovieService.getMoviesByGenre(
                            Genre.genres[index].id,
                          );
                        });
                      },
                      child: Text(Genre.genres[index].name),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedGenre == Genre.genres[index].id
                            ? Colors.white
                            : Colors.grey[500],
                        foregroundColor: Colors.black,
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                );
              },
              itemCount: Genre.genres.length,
            ),
          ),
        ),
        SizedBox(height: 16),
        Expanded(
          child: FutureBuilder(
            future: movies,
            builder: (context, snapshot) {
              final moviesData = snapshot.data ?? [];

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.1 / 4,
                ),
                itemBuilder: (context, index) {
                  return MovieCard(movie: moviesData[index]);
                },
                itemCount: moviesData.length,
              );
            },
          ),
        ),
      ],
    );
  }
}
