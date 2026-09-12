import '../../domain/entities/movie_detail.dart';

class MovieDetailModel extends MovieDetail {
  const MovieDetailModel({
    required super.id,
    required super.title,
    super.overview,
    super.posterPath,
    super.backdropPath,
    required super.voteAverage,
    required super.voteCount,
    super.releaseDate,
    super.runtime,
    super.genres,
    super.tagline,
    super.status,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    List<String> genreNames = [];
    if (json['genres'] is List) {
      genreNames = (json['genres'] as List)
          .map((g) => g['name'] as String? ?? '')
          .where((name) => name.isNotEmpty)
          .toList();
    }

    return MovieDetailModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? json['name'] ?? 'Untitled',
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: json['vote_count'] is int ? json['vote_count'] : int.tryParse(json['vote_count']?.toString() ?? '0') ?? 0,
      releaseDate: json['release_date'] ?? json['first_air_date'] as String?,
      runtime: json['runtime'] as int?,
      genres: genreNames,
      tagline: json['tagline'] as String?,
      status: json['status'] as String?,
    );
  }
}
