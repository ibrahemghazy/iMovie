import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iMovie/cubits/details_cubit/cubit/details_cubit.dart';
import 'package:iMovie/widgets/details_widgets/movie_cast_section.dart';
import 'package:iMovie/widgets/details_widgets/movie_director_section.dart';
import 'package:iMovie/widgets/details_widgets/movie_genres_section.dart';
import 'package:iMovie/widgets/details_widgets/movie_header_section.dart';
import 'package:iMovie/widgets/details_widgets/movie_overview_section.dart';
import 'package:iMovie/widgets/details_widgets/movie_player_section.dart';

class MovieDetailsViewBody
    extends StatelessWidget {
  const MovieDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final movie = context
        .read<DetailsCubit>()
        .movie!;

    return SingleChildScrollView(
      child: Column(
        children: [
          MovieHeaderSection(movie: movie),
          const SizedBox(height: 10),
          MovieGenresSection(movie: movie),
          SizedBox(height: 10),
          MovieDirectorSection(movie: movie),
          const SizedBox(height: 15),
          MovieCastSection(movie: movie),
          MovieOverviewSection(movie: movie),
          MoviePlayerSection(movie: movie),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
