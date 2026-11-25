import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/movie_cubit/movie_state.dart';
import 'package:iMovie/services/movie_service.dart';

class MovieCubit extends Cubit<MovieState> {
  MovieCubit() : super(MovieInitial());

  Future<void> getMovies() async {
    emit(MovieLoading());

    try {
      var movies = await MovieService()
          .getMovies();

      emit(MovieSuccess(movies));
    } catch (e) {
      emit(MovieFailure());
    }
  }
}

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:movie_app/cubits/movie_cubit/movie_state.dart';
// import 'package:movie_app/services/movie_service.dart';
// import 'package:movie_app/models/movie_model.dart';

// class MovieCubit extends Cubit<MovieState> {
//   MovieCubit() : super(MovieInitial());

//   Future<void> getMovies() async {
//     emit(MovieLoading());

//     var box = Hive.box('movies_box');

//     try {
//       var movies = await MovieService()
//           .getMovies();

//       await box.put(
//         'movies',
//         movies.map((movie) {
//           return {
//             'title': movie.title,
//             'poster': movie.poster,
//           };
//         }).toList(),
//       );

//       emit(MovieSuccess(movies));
//     } catch (e) {
//       var cachedMovies = box.get('movies');

//       if (cachedMovies != null &&
//           cachedMovies.isNotEmpty) {
//         var movies = cachedMovies.map<MovieModel>(
//           (movie) {
//             return MovieModel(
//               title: movie['title'],
//               poster: movie['poster'],
//             );
//           },
//         ).toList();

//         emit(MovieSuccess(movies));
//       } else {
//         emit(MovieFailure());
//       }
//     }
//   }
// }
