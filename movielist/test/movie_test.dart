import 'package:flutter_test/flutter_test.dart';
import 'package:movielist/movie.dart';

void main() {
  test('Movie.fromJson parses fields and rating', () {
    final movie = Movie.fromJson({
      'Title': 'Avatar',
      'Genre': 'Action',
      'imdbRating': '7.9',
      'Poster': 'http://x/y.jpg',
    });
    expect(movie.title, 'Avatar');
    expect(movie.ratingValue, 7.9);
    expect(movie.isRated, isTrue);
  });

  test('unrated movie is handled', () {
    final movie = Movie.fromJson({'Title': 'X', 'imdbRating': 'N/A'});
    expect(movie.isRated, isFalse);
    expect(movie.ratingValue, 0);
  });
}
