import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/models/movie_model.dart';

class MovieCastSection extends StatelessWidget {
  final MovieModel movie;

  const MovieCastSection({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final cast =
        movie.cast?.take(10).toList() ?? [];

    return Column(
      children: [
        Text(
          'Cast',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kColor,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cast.length,
            itemBuilder: (context, index) {
              final actor = cast[index];

              return Padding(
                padding: const EdgeInsets.only(
                  right: 12,
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage:
                          actor['profile_path'] !=
                              null
                          ? NetworkImage(
                              'https://image.tmdb.org/t/p/w200${actor['profile_path']}',
                            )
                          : null,
                      child:
                          actor['profile_path'] ==
                              null
                          ? const Icon(
                              Icons.person,
                            )
                          : null,
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: 110,
                      child: Chip(
                        label: Text(
                          actor['name'] ?? '',
                          style: TextStyle(
                            fontSize: 12,
                            color: kColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
