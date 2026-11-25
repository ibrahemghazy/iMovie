import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieGenresSection extends StatelessWidget {
  final MovieModel movie;

  const MovieGenresSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children:
          movie.genres?.map((genre) {
            return Chip(
              label: Text(
                genre['name'],
                style: TextStyle(
                  color: kColor,
                  fontStyle: FontStyle.italic,
                ),
              ),
            );
          }).toList() ??
          [],
    );
  }
}
