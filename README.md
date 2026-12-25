# Movie List

A Flutter app that reads movie data from a local JSON file and shows it in an interactive list, with search and a detail page for each movie.

## Features

- **Top-rated list**: movies are loaded asynchronously with `FutureBuilder` and sorted by IMDb rating, highest first. Each row shows the poster, title, genre and rating.
- **Search**: a search bar filters movies by title, ignoring case and matching partial text, like SQL's `ILIKE '%text%'`. Searching `vatar` finds *Avatar*.
- **Movie details**: tapping a movie opens a page with the poster, rating, year, genre, runtime, age rating, director, actors, awards and plot. The page scrolls, so nothing overflows, and the AppBar shows the movie name with a back button.


## Screenshots

| Movie list | Search | Movie details |
| :---: | :---: | :---: |
| ![Movie list](screenshots/list.png) | ![Search](screenshots/search.png) | ![Movie details](screenshots/details.png) |

## Project structure

```
movie-list/
├── screenshots/              # README screenshots
└── movielist/
    ├── assets/movies.json    # movie data
    └── lib/
        ├── main.dart               # app entry, list page, search, movie tile
        ├── movie.dart              # Movie model with fromJson
        └── movie_detail_page.dart  # movie detail route
```

## How it works

1. `rootBundle.loadString` reads `assets/movies.json`, and `jsonDecode` parses it.
2. Each entry becomes a `Movie` through `Movie.fromJson`.
3. The list is sorted by `imdbRating` in descending order. Unrated movies (`"N/A"`) count as 0 and go to the bottom.
4. The search compares `title.toLowerCase().contains(query.toLowerCase())`.
5. Tapping a tile pushes `MovieDetailPage` with `Navigator.push`, passing the selected `Movie`.

## Getting started

Requirements: [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.13.5`).

```bash
cd movielist
flutter pub get
flutter run
```

Poster images are loaded from the network, so an internet connection is needed to see them.
