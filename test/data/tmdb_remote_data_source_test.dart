import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movie_app/core/network/dio_client.dart';
import 'package:movie_app/data/datasources/mock_local_data_source.dart';
import 'package:movie_app/data/datasources/tmdb_remote_data_source.dart';

class _MockDioClient extends Mock implements DioClient {}

void main() {
  late _MockDioClient mockClient;
  late MockLocalDataSource mockLocalDataSource;

  setUp(() {
    mockClient = _MockDioClient();
    mockLocalDataSource = MockLocalDataSource();
  });

  test('returns mock data without calling API when TMDB_API_KEY is missing',
      () async {
    final dataSource = TmdbRemoteDataSourceImpl(
      client: mockClient,
      mockDataSource: mockLocalDataSource,
      hasApiKey: () => false,
    );

    final movies = await dataSource.getTrendingMovies();

    expect(movies, isNotEmpty);
    verifyNever(() => mockClient.get(any(), queryParameters: any(named: 'queryParameters')));
  });

  test('parses remote movies when TMDB_API_KEY is configured', () async {
    when(
      () => mockClient.get(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer(
      (_) async => Response(
        requestOptions: RequestOptions(path: '/trending/all/week'),
        statusCode: 200,
        data: {
          'results': [
            {
              'id': 101,
              'title': 'Inception',
              'overview': 'Dream heist.',
              'vote_average': 8.8,
            },
          ],
        },
      ),
    );

    final dataSource = TmdbRemoteDataSourceImpl(
      client: mockClient,
      mockDataSource: mockLocalDataSource,
      hasApiKey: () => true,
    );

    final movies = await dataSource.getTrendingMovies();

    expect(movies, hasLength(1));
    expect(movies.first.title, 'Inception');
  });

  test('falls back to mock data when remote request fails', () async {
    when(
      () => mockClient.get(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/movie/popular'),
        type: DioExceptionType.connectionError,
      ),
    );

    final dataSource = TmdbRemoteDataSourceImpl(
      client: mockClient,
      mockDataSource: mockLocalDataSource,
      hasApiKey: () => true,
    );

    final movies = await dataSource.getPopularMovies();

    expect(movies, isNotEmpty);
  });
}
