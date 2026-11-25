import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieService {
  Future<List<MovieModel>> getMovies() async {
    var response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/discover/movie?api_key=$apiKey',
      ),
    );

    var data = jsonDecode(response.body);

    List<MovieModel> movies = [];

    for (var movie in data['results']) {
      movies.add(MovieModel.fromJson(movie));
    }

    return movies;
  }

  Future<MovieModel> getMovieDetails(
    int id,
  ) async {
    var response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/movie/$id?api_key=$apiKey&append_to_response=credits,videos',
      ),
    );

    var data = jsonDecode(response.body);

    return MovieModel.fromJson(data);
  }

  Future<List<MovieModel>> searchMovies(
    String query,
  ) async {
    var response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/search/movie?api_key=$apiKey&query=$query',
      ),
    );

    var data = jsonDecode(response.body);

    List<MovieModel> movies = [];

    for (var movie in data['results']) {
      movies.add(MovieModel.fromJson(movie));
    }

    return movies;
  }
}
