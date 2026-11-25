class MovieModel {
  String? poster;
  String? title;
  String? date;
  int? id;
  String? overview;
  double? rating;
  List<dynamic>? genres;
  List<dynamic>? cast;
  String? director;
  String? imdbId;

  MovieModel({
    this.poster,
    this.title,
    this.date,
    this.id,
    this.overview,
    this.rating,
    this.genres,
    this.cast,
    this.director,
    this.imdbId,
  });

  factory MovieModel.fromJson(json) {
    String? director;

    if (json['credits'] != null) {
      for (var person
          in json['credits']['crew']) {
        if (person['job'] == 'Director') {
          director = person['name'];
          break;
        }
      }
    }

    return MovieModel(
      id: json['id'],
      poster: json['poster_path'],
      title: json['title'],
      date: json['release_date'],
      overview: json['overview'],
      rating: (json['vote_average'] as num?)
          ?.toDouble(),
      genres: json['genres'],
      cast: json['credits']?['cast'],
      director: director,
      imdbId: json['imdb_id'],
    );
  }
}
