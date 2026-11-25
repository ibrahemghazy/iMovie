import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieOverviewSection
    extends StatelessWidget {
  final MovieModel movie;

  const MovieOverviewSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Overview',
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontStyle: FontStyle.italic,
            height: 1.5,
            color: kColor,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            movie.overview ??
                'No overview available',
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.6,
              color: kColor,
            ),
          ),
        ),
      ],
    );
  }
}
