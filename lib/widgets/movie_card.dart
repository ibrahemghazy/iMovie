import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';
import 'package:iMovie/views/movie_details_view.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.movie,
  });
  final MovieModel movie;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return MovieDetailsView(
                movieId: movie.id!,
              );
            },
          ),
        );
      },
      child: Column(
        children: [
          Image.network(
            'https://image.tmdb.org/t/p/w500${movie.poster}',
            height: 220,
            width: 160,
            fit: BoxFit.cover,
            errorBuilder:
                (context, error, stackTrace) {
                  return Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYrCt-Dyik4QrmT4T3HXcpVtnaJan9YLEUuXjIcouRhQ&s=10',
                    height: 220,
                    width: 160,
                    fit: BoxFit.cover,
                  );
                },
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(
              left: 5.0,
            ),
            child: Text(
              movie.title ?? ' ',
              style: TextStyle(
                fontSize: 17,
                color: kColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            movie.date ?? ' ',
            style: TextStyle(color: kColor),
          ),
        ],
      ),
    );
  }
}
