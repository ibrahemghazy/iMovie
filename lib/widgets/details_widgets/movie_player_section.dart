import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';
import 'package:iMovie/views/movie_player_view.dart';

class MoviePlayerSection extends StatelessWidget {
  final MovieModel movie;

  const MoviePlayerSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    if (movie.imdbId == null ||
        movie.imdbId!.isEmpty) {
      return const SizedBox();
    }

    return Padding(
      padding: const EdgeInsets.all(8),
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MoviePlayerView(
                imdbId: movie.imdbId!,
              ),
            ),
          );
        },
        icon: Icon(
          Icons.play_arrow,
          color: kColor,
        ),
        label: Text(
          'Watch Movie',
          style: TextStyle(color: kColor),
        ),
      ),
    );
  }
}
