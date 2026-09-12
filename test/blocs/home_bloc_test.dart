import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movie_app/domain/entities/movie.dart';
import 'package:movie_app/domain/repositories/movie_repository.dart';
import 'package:movie_app/presentation/blocs/home/home_bloc.dart';
import 'package:movie_app/presentation/blocs/home/home_state.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late HomeBloc homeBloc;
  late MockMovieRepository mockRepository;

  const tMovie = Movie(
    id: 1,
    title: 'Test Movie',
    voteAverage: 8.5,
    voteCount: 100,
    posterPath: '/path.jpg',
  );

  final tMovies = [tMovie];

  setUp(() {
    mockRepository = MockMovieRepository();
    homeBloc = HomeBloc(repository: mockRepository);
  });

  tearDown(() {
    homeBloc.close();
  });

  test('initial state should be HomeInitial', () {
    expect(homeBloc.state, equals(HomeInitial()));
  });

  blocTest<HomeBloc, HomeState>(
    'emits [HomeLoading, HomeLoaded] when LoadHomeDataEvent is added and data is fetched successfully',
    build: () {
      when(() => mockRepository.getTrendingMovies()).thenAnswer((_) async => tMovies);
      when(() => mockRepository.getPopularMovies()).thenAnswer((_) async => tMovies);
      when(() => mockRepository.getNowPlayingMovies()).thenAnswer((_) async => tMovies);
      when(() => mockRepository.getTopRatedMovies()).thenAnswer((_) async => tMovies);
      return homeBloc;
    },
    act: (bloc) => bloc.add(const LoadHomeDataEvent()),
    expect: () => [
      HomeLoading(),
      HomeLoaded(
        featuredMovie: tMovie,
        trendingMovies: tMovies,
        popularMovies: tMovies,
        nowPlayingMovies: tMovies,
        topRatedMovies: tMovies,
      ),
    ],
    verify: (_) {
      verify(() => mockRepository.getTrendingMovies()).called(1);
      verify(() => mockRepository.getPopularMovies()).called(1);
      verify(() => mockRepository.getNowPlayingMovies()).called(1);
      verify(() => mockRepository.getTopRatedMovies()).called(1);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'emits [HomeLoading, HomeError] when repository throws an exception',
    build: () {
      when(() => mockRepository.getTrendingMovies()).thenThrow(Exception('Network Error'));
      when(() => mockRepository.getPopularMovies()).thenAnswer((_) async => tMovies);
      when(() => mockRepository.getNowPlayingMovies()).thenAnswer((_) async => tMovies);
      when(() => mockRepository.getTopRatedMovies()).thenAnswer((_) async => tMovies);
      return homeBloc;
    },
    act: (bloc) => bloc.add(const LoadHomeDataEvent()),
    expect: () => [
      HomeLoading(),
      isA<HomeError>(),
    ],
  );
}
