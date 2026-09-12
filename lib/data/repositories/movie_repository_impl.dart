import '../../domain/entities/cast.dart';
import '../../domain/entities/movie.dart';
import '../../domain/entities/movie_detail.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/tmdb_remote_data_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  final TmdbRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Movie>> getTrendingMovies() async {
    return await remoteDataSource.getTrendingMovies();
  }

  @override
  Future<List<Movie>> getPopularMovies() async {
    return await remoteDataSource.getPopularMovies();
  }

  @override
  Future<List<Movie>> getNowPlayingMovies() async {
    return await remoteDataSource.getNowPlayingMovies();
  }

  @override
  Future<List<Movie>> getTopRatedMovies() async {
    return await remoteDataSource.getTopRatedMovies();
  }

  @override
  Future<List<Movie>> getUpcomingMovies({int page = 1}) async {
    return await remoteDataSource.getUpcomingMovies(page: page);
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    return await remoteDataSource.searchMovies(query, page: page);
  }

  @override
  Future<MovieDetail> getMovieDetails(int movieId) async {
    return await remoteDataSource.getMovieDetails(movieId);
  }

  @override
  Future<List<CastMember>> getMovieCast(int movieId) async {
    return await remoteDataSource.getMovieCast(movieId);
  }

  @override
  Future<List<Movie>> getSimilarMovies(int movieId) async {
    return await remoteDataSource.getSimilarMovies(movieId);
  }
}
