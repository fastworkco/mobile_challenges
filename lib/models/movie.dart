class Movie {
  final int id;
  final String title;
  final String thumbnail;
  final double rating;
  final List<String> genres;

  Movie({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.rating,
    required this.genres,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      rating: json['rating'].toDouble(),
      genres: List<String>.from(json['genres']),
    );
  }
}

class MovieDetail extends Movie {
  final String sypnosis;
  final String fullDescription;
  final List<Cast> casts;

  MovieDetail({
    required int id,
    required String title,
    required String thumbnail,
    required double rating,
    required List<String> genres,
    required this.sypnosis,
    required this.fullDescription,
    required this.casts,
  }) : super(
          id: id,
          title: title,
          thumbnail: thumbnail,
          rating: rating,
          genres: genres,
        );

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      rating: json['review_rating'].toDouble(),
      genres: List<String>.from(json['genres']),
      sypnosis: json['sypnosis'],
      fullDescription: json['full_description'],
      casts: (json['casts'] as List)
          .map((castJson) => Cast.fromJson(castJson))
          .toList(),
    );
  }
}

class Cast {
  final int actorId;
  final String actorName;
  final String role;

  Cast({
    required this.actorId,
    required this.actorName,
    required this.role,
  });

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      actorId: json['actor_id'],
      actorName: json['actor_name'],
      role: json['role'],
    );
  }
}
