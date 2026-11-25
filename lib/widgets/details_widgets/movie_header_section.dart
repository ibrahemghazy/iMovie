import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieHeaderSection extends StatelessWidget {
  final MovieModel movie;

  const MovieHeaderSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          'https://image.tmdb.org/t/p/w500${movie.poster}',
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        const SizedBox(height: 15),

        Text(
          movie.title ?? '',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kColor,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            const SizedBox(width: 10),
            Text(
              'Rating : ${movie.rating?.toStringAsFixed(1) ?? ''}',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: kColor,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.star,
              color: Colors.amber,
            ),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            const SizedBox(width: 10),
            Text(
              'Release Date : ${movie.date ?? ''}',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: const Color(0xFFA27439),
              ),
            ),
            Icon(
              Icons.calendar_month,
              color: kColor,
            ),
          ],
        ),
      ],
    );
  }
}
