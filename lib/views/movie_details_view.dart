import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/details_cubit/cubit/details_cubit.dart';
import 'package:iMovie/cubits/details_cubit/cubit/details_state.dart';
import 'package:iMovie/widgets/movie_details_view_body.dart';

class MovieDetailsView extends StatelessWidget {
  const MovieDetailsView({
    super.key,
    required this.movieId,
  });

  final int movieId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DetailsCubit()
            ..getMovieDetails(movieId),
      child: Scaffold(
        body: BlocBuilder<DetailsCubit, DetailsState>(
          builder: (context, state) {
            if (state is DetailsLoading) {
              return const Center(
                child:
                    CircularProgressIndicator(),
              );
            }

            if (state is DetailsSuccess) {
              return const MovieDetailsViewBody();
            }

            if (state is DetailsFailure) {
              return const Center(
                child: Text(
                  'Something went wrong',
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
