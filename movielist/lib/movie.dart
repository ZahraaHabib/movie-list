class Movie {
  final String genre;
  final String imdbRating;
  final String title;
  final String poster;
  final String year;
  final String runtime;
  final String director;
  final String actors;
  final String plot;
  final String awards;
  final String rated;

  Movie(
    this.genre,
    this.imdbRating,
    this.title,
    this.poster, {
    this.year = 'N/A',
    this.runtime = 'N/A',
    this.director = 'N/A',
    this.actors = 'N/A',
    this.plot = 'N/A',
    this.awards = 'N/A',
    this.rated = 'N/A',
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    String s(String key) => (json[key] ?? 'N/A').toString();
    return Movie(
      s('Genre'),
      s('imdbRating'),
      s('Title'),
      s('Poster'),
      year: s('Year'),
      runtime: s('Runtime'),
      director: s('Director'),
      actors: s('Actors'),
      plot: s('Plot'),
      awards: s('Awards'),
      rated: s('Rated'),
    );
  }

  double get ratingValue => double.tryParse(imdbRating) ?? 0;

  bool get isRated => double.tryParse(imdbRating) != null;
}
