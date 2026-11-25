import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/movie_cubit/movie_cubit.dart';
import 'package:iMovie/cubits/search_cubit/cubit/search_cubit.dart';
import 'package:iMovie/cubits/search_cubit/cubit/search_state.dart';
import 'package:iMovie/widgets/custom_app_bar.dart';
import 'package:iMovie/widgets/movies_list.dart';
import 'package:iMovie/widgets/search_movies_list.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MovieCubit()..getMovies(),
        ),
        BlocProvider(
          create: (context) => SearchCubit(),
        ),
      ],
      child: Scaffold(
        body: Builder(
          builder: (context) {
            return Column(
              children: [
                SizedBox(height: 12),
                CustomAppBar(
                  onChanged: (query) {
                    if (query.isEmpty) {
                      context
                          .read<SearchCubit>()
                          .clearSearch();
                    } else {
                      context
                          .read<SearchCubit>()
                          .searchMovies(query);
                    }
                  },
                ),
                Expanded(
                  child:
                      BlocBuilder<
                        SearchCubit,
                        SearchState
                      >(
                        builder: (context, state) {
                          if (state
                              is SearchInitial) {
                            return MoviesList();
                          }

                          return SearchMoviesList();
                        },
                      ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
// Apikey   =>    8f1ab0af74daf4ca8f0ef45f969db5c7