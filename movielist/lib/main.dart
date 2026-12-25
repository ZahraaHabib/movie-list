import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'movie.dart';
import 'movie_detail_page.dart';

void main() {
  runApp(const MyApp());
}

Future<List<Movie>> loadMovies() async {
  final raw = await rootBundle.loadString('assets/movies.json');
  final List<dynamic> data = jsonDecode(raw);
  final movies = data
      .map((e) => Movie.fromJson(e as Map<String, dynamic>))
      .toList();
  movies.sort((a, b) => b.ratingValue.compareTo(a.ratingValue));
  return movies;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MovieListPage(),
    );
  }
}

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  late final Future<List<Movie>> _moviesFuture = loadMovies();
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(
          'Top Rated Movies',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<List<Movie>>(
        future: _moviesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final q = _query.trim().toLowerCase();
          final all = snapshot.data ?? [];
          final movies = q.isEmpty
              ? all
              : all.where((m) => m.title.toLowerCase().contains(q)).toList();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                child: TextField(
                  controller: _controller,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search movies by name',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _controller.clear();
                              setState(() => _query = '');
                            },
                          ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: movies.isEmpty
                    ? const Center(child: Text('No movies found'))
                    : ListView.builder(
                        itemCount: movies.length,
                        itemBuilder: (context, index) =>
                            MovieTile(movie: movies[index]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class MovieTile extends StatelessWidget {
  const MovieTile({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => MovieDetailPage(movie: movie)),
        ),
        contentPadding: const EdgeInsets.all(8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.network(
            movie.poster,
            width: 56,
            height: 84,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const SizedBox(
              width: 56,
              height: 84,
              child: Icon(Icons.movie, size: 32),
            ),
          ),
        ),
        title: Text(
          movie.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          movie.genre,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              movie.isRated ? Icons.star : Icons.star_border,
              color: movie.isRated ? Colors.amber : Colors.grey,
              size: 18,
            ),
            const SizedBox(width: 2),
            Text(movie.isRated ? movie.imdbRating : '–'),
          ],
        ),
      ),
    );
  }
}
