# iMovie

A Flutter movie app powered by [TMDB](https://www.themoviedb.org/). Browse movies, read the details, watch trailers and keep a list of favourites that works offline.

## Features

- Browse movies from TMDB
- Search for a movie by title
- Movie details with rating, overview and release date
- Watch the trailer inside the app
- Save favourites locally with Hive, available without a connection

## Built with

- **Flutter / Dart** for the app
- **TMDB REST API** for movie data
- **Hive** for local favourites
- **flutter_dotenv** to keep the API key out of the source code

## Getting started

```bash
git clone https://github.com/ibrahemghazy/iMovie.git
cd iMovie
flutter pub get
```

Copy `.env.example` to `.env` and put your own TMDB API key in it:

```bash
cp .env.example .env
```

Then run the app:

```bash
flutter run
```

You need your own free API key from [TMDB](https://developer.themoviedb.org/docs/getting-started). The app will not fetch data without one.
