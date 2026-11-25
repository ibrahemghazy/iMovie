import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/details_cubit/cubit/details_state.dart';
import 'package:iMovie/models/movie_model.dart';
import 'package:iMovie/services/movie_service.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit() : super(DetailsInitial());
  MovieModel? movie;
  Future<void> getMovieDetails(int id) async {
    emit(DetailsLoading());

    try {
      movie = await MovieService()
          .getMovieDetails(id);

      emit(DetailsSuccess());
    } catch (e) {
      emit(DetailsFailure());
    }
  }
}
