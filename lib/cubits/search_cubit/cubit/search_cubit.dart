import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/search_cubit/cubit/search_state.dart';
import 'package:iMovie/services/movie_service.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  Timer? _debounce;

  Future<void> searchMovies(String query) async {
    _debounce?.cancel();

    _debounce = Timer(
      const Duration(milliseconds: 1500),
      () async {
        emit(SearchLoading());

        try {
          var movies = await MovieService()
              .searchMovies(query);

          if (movies.isEmpty) {
            emit(SearchFailure());
          } else {
            emit(SearchSuccess(movies));
          }
        } catch (e) {
          emit(SearchFailure());
        }
      },
    );
  }

  void clearSearch() {
    _debounce?.cancel();
    emit(SearchInitial());
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
