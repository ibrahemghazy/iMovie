import 'package:iMovie/models/movie_model.dart';

abstract class MovieState {}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class MovieSuccess extends MovieState {
  final List<MovieModel> movies;

  MovieSuccess(this.movies);
}

class MovieFailure extends MovieState {}
