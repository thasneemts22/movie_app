import '../entities/movie.dart';
import '../entities/movie_detail.dart';
import '../entities/cast.dart';

abstract class MovieRepository {
  Future<List<Movie>> getTrendingMovies();
  Future<List<Movie>> getPopularMovies();
  Future<List<Movie>> getNowPlayingMovies();
  Future<List<Movie>> getTopRatedMovies();
  Future<List<Movie>> getUpcomingMovies({int page = 1});
  Future<List<Movie>> searchMovies(String query, {int page = 1});
  Future<MovieDetail> getMovieDetails(int movieId);
  Future<List<CastMember>> getMovieCast(int movieId);
  Future<List<Movie>> getSimilarMovies(int movieId);
}
