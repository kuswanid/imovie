import 'package:flutter/material.dart';
import 'package:imovie/data/movie_service.dart';
import 'package:imovie/models/movie.dart';
import 'package:imovie/widgets/movie_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchController = TextEditingController();
  Future<List<Movie>>? movies;

  void onSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() => movies = null);
      return;
    }

    setState(() {
      movies = MovieService.searchMovies(query.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: searchController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search movies...',
              hintStyle: const TextStyle(color: Colors.white70),
              prefixIcon: const Icon(Icons.search, color: Colors.white),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: onSearch,
          ),
        ),

        Expanded(
          child: movies == null
              ? const Center(
                  child: Text(
                    'Type something to search',
                    style: TextStyle(color: Colors.white70),
                  ),
                )
              : FutureBuilder<List<Movie>>(
                  future: movies,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    }

                    final moviesData = snapshot.data ?? [];
                    if (moviesData.isEmpty) {
                      return const Center(
                        child: Text(
                          'No movies found',
                          style: TextStyle(color: Colors.white70),
                        ),
                      );
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 2.1 / 4,
                          ),
                      itemCount: moviesData.length,
                      itemBuilder: (context, index) {
                        return MovieCard(movie: moviesData[index]);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
