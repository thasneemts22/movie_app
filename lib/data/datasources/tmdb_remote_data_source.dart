import '../../core/constants/api_constants.dart';
import '../../core/errors/failures.dart';
import '../../core/network/dio_client.dart';
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../models/cast_model.dart';
import 'mock_local_data_source.dart';

abstract class TmdbRemoteDataSource {
  Future<List<MovieModel>> getTrendingMovies();
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getNowPlayingMovies();
  Future<List<MovieModel>> getTopRatedMovies();
  Future<List<MovieModel>> getUpcomingMovies({int page = 1});
  Future<List<MovieModel>> searchMovies(String query, {int page = 1});
  Future<MovieDetailModel> getMovieDetails(int movieId);
  Future<List<CastModel>> getMovieCast(int movieId);
  Future<List<MovieModel>> getSimilarMovies(int movieId);
}

class TmdbRemoteDataSourceImpl implements TmdbRemoteDataSource {
  final DioClient client;
  final MockLocalDataSource mockDataSource;

  TmdbRemoteDataSourceImpl({
    required this.client,
    MockLocalDataSource? mockDataSource,
  }) : mockDataSource = mockDataSource ?? MockLocalDataSource();

  @override
  Future<List<MovieModel>> getTrendingMovies() async {
    try {
      final response = await client.get(ApiConstants.trendingWeek);
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Failed to load trending movies', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockTrendingMovies();
    }
  }

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    try {
      final response = await client.get(ApiConstants.popularMovies);
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Failed to load popular movies', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockPopularMovies();
    }
  }

  @override
  Future<List<MovieModel>> getNowPlayingMovies() async {
    try {
      final response = await client.get(ApiConstants.nowPlayingMovies);
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Failed to load now playing movies', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockNowPlayingMovies();
    }
  }

  @override
  Future<List<MovieModel>> getTopRatedMovies() async {
    try {
      final response = await client.get(ApiConstants.topRatedMovies);
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Failed to load top rated movies', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockTopRatedMovies();
    }
  }

  @override
  Future<List<MovieModel>> getUpcomingMovies({int page = 1}) async {
    try {
      final response = await client.get(
        ApiConstants.upcomingMovies,
        queryParameters: {'page': page},
      );
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Failed to load upcoming movies', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockUpcomingMovies();
    }
  }

  @override
  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) async {
    if (query.trim().isEmpty) return [];
    try {
      final response = await client.get(
        ApiConstants.searchMovie,
        queryParameters: {'query': query, 'page': page},
      );
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).toList();
      }
      throw ServerFailure('Search request failed', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.searchMockMovies(query);
    }
  }

  @override
  Future<MovieDetailModel> getMovieDetails(int movieId) async {
    try {
      final response = await client.get('${ApiConstants.movieDetails}/$movieId');
      if (response.statusCode == 200 && response.data != null) {
        return MovieDetailModel.fromJson(response.data as Map<String, dynamic>);
      }
      throw ServerFailure('Failed to load movie details', statusCode: response.statusCode);
    } catch (e) {
      return mockDataSource.getMockMovieDetails(movieId);
    }
  }

  @override
  Future<List<CastModel>> getMovieCast(int movieId) async {
    try {
      final response = await client.get('${ApiConstants.movieDetails}/$movieId/credits');
      if (response.statusCode == 200 && response.data != null) {
        final castList = response.data['cast'] as List<dynamic>? ?? [];
        return castList.map((json) => CastModel.fromJson(json as Map<String, dynamic>)).take(12).toList();
      }
      return mockDataSource.getMockCast(movieId);
    } catch (e) {
      return mockDataSource.getMockCast(movieId);
    }
  }

  @override
  Future<List<MovieModel>> getSimilarMovies(int movieId) async {
    try {
      final response = await client.get('${ApiConstants.movieDetails}/$movieId/similar');
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        return results.map((json) => MovieModel.fromJson(json as Map<String, dynamic>)).take(10).toList();
      }
      return mockDataSource.getMockPopularMovies();
    } catch (e) {
      return mockDataSource.getMockPopularMovies();
    }
  }
}
