import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieDirectorSection
    extends StatelessWidget {
  final MovieModel movie;

  const MovieDirectorSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 10),
        Text(
          "Director : ${movie.director ?? 'unknown'}",
          style: TextStyle(
            color: kColor,
            fontStyle: FontStyle.italic,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
