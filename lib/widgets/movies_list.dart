import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/movie_cubit/movie_cubit.dart';
import 'package:iMovie/cubits/movie_cubit/movie_state.dart';
import 'package:iMovie/widgets/movie_card.dart';

class MoviesList extends StatelessWidget {
  const MoviesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieCubit, MovieState>(
      builder: (context, state) {
        if (state is MovieLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is MovieSuccess) {
          return GridView.builder(
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                ),
            itemCount: state.movies.length,
            itemBuilder: (context, index) {
              return MovieCard(
                movie: state.movies[index],
              );
            },
          );
        }
        if (state is MovieFailure) {
          return const Center(
            child: Text('Something went wrong'),
          );
        }

        return const SizedBox();
      },
    );
  }
}
