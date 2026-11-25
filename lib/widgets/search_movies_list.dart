import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/search_cubit/cubit/search_cubit.dart';
import 'package:iMovie/cubits/search_cubit/cubit/search_state.dart';
import 'package:iMovie/widgets/movie_card.dart';

class SearchMoviesList extends StatelessWidget {
  const SearchMoviesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is SearchSuccess) {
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

        if (state is SearchFailure) {
          return const Center(
            child: Text('No movies found'),
          );
        }

        return const SizedBox();
      },
    );
  }
}
