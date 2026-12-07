import '../../core/constants/api_constants.dart';
import '../../core/errors/failures.dart';
import '../../core/network/dio_client.dart';
import '../models/cast_model.dart';
import '../models/movie_detail_model.dart';
import '../models/movie_model.dart';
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
  final bool Function() _hasApiKey;

  TmdbRemoteDataSourceImpl({
    required this.client,
    MockLocalDataSource? mockDataSource,
    bool Function()? hasApiKey,
  })  : mockDataSource = mockDataSource ?? MockLocalDataSource(),
        _hasApiKey = hasApiKey ?? (() => ApiConstants.hasApiKey);

  /// Executes [remoteCall] when an API key is configured; otherwise falls back
  /// immediately to [fallback] so offline/demo runs avoid unnecessary 401 calls.
  Future<T> _fetchOrFallback<T>(
    Future<T> Function() remoteCall,
    T Function() fallback,
  ) async {
    if (!_hasApiKey()) return fallback();
    try {
      return await remoteCall();
    } catch (_) {
      return fallback();
    }
  }

  Future<List<MovieModel>> _getMovieList(
    String path, {
    Map<String, dynamic>? queryParameters,
    required String errorMessage,
    required List<MovieModel> Function() fallback,
    int? limit,
  }) {
    return _fetchOrFallback(() async {
      final response = await client.get(path, queryParameters: queryParameters);
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        final movies = results
            .map((json) => MovieModel.fromJson(json as Map<String, dynamic>))
            .toList();
        return limit != null ? movies.take(limit).toList() : movies;
      }
      throw ServerFailure(errorMessage, statusCode: response.statusCode);
    }, fallback);
  }

  @override
  Future<List<MovieModel>> getTrendingMovies() => _getMovieList(
        ApiConstants.trendingWeek,
        errorMessage: 'Failed to load trending movies',
        fallback: mockDataSource.getMockTrendingMovies,
      );

  @override
  Future<List<MovieModel>> getPopularMovies() => _getMovieList(
        ApiConstants.popularMovies,
        errorMessage: 'Failed to load popular movies',
        fallback: mockDataSource.getMockPopularMovies,
      );

  @override
  Future<List<MovieModel>> getNowPlayingMovies() => _getMovieList(
        ApiConstants.nowPlayingMovies,
        errorMessage: 'Failed to load now playing movies',
        fallback: mockDataSource.getMockNowPlayingMovies,
      );

  @override
  Future<List<MovieModel>> getTopRatedMovies() => _getMovieList(
        ApiConstants.topRatedMovies,
        errorMessage: 'Failed to load top rated movies',
        fallback: mockDataSource.getMockTopRatedMovies,
      );

  @override
  Future<List<MovieModel>> getUpcomingMovies({int page = 1}) => _getMovieList(
        ApiConstants.upcomingMovies,
        queryParameters: {'page': page},
        errorMessage: 'Failed to load upcoming movies',
        fallback: mockDataSource.getMockUpcomingMovies,
      );

  @override
  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) async {
    if (query.trim().isEmpty) return [];
    return _getMovieList(
      ApiConstants.searchMovie,
      queryParameters: {'query': query, 'page': page},
      errorMessage: 'Search request failed',
      fallback: () => mockDataSource.searchMockMovies(query),
    );
  }

  @override
  Future<MovieDetailModel> getMovieDetails(int movieId) {
    return _fetchOrFallback(() async {
      final response = await client.get('${ApiConstants.movieDetails}/$movieId');
      if (response.statusCode == 200 && response.data != null) {
        return MovieDetailModel.fromJson(response.data as Map<String, dynamic>);
      }
      throw ServerFailure(
        'Failed to load movie details',
        statusCode: response.statusCode,
      );
    }, () => mockDataSource.getMockMovieDetails(movieId));
  }

  @override
  Future<List<CastModel>> getMovieCast(int movieId) {
    return _fetchOrFallback(() async {
      final response =
          await client.get('${ApiConstants.movieDetails}/$movieId/credits');
      if (response.statusCode == 200 && response.data != null) {
        final castList = response.data['cast'] as List<dynamic>? ?? [];
        return castList
            .map((json) => CastModel.fromJson(json as Map<String, dynamic>))
            .take(12)
            .toList();
      }
      return mockDataSource.getMockCast(movieId);
    }, () => mockDataSource.getMockCast(movieId));
  }

  @override
  Future<List<MovieModel>> getSimilarMovies(int movieId) => _getMovieList(
        '${ApiConstants.movieDetails}/$movieId/similar',
        errorMessage: 'Failed to load similar movies',
        limit: 10,
        fallback: mockDataSource.getMockPopularMovies,
      );
}
