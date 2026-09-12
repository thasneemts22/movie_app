import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movie_app/domain/entities/movie.dart';
import 'package:movie_app/domain/repositories/movie_repository.dart';
import 'package:movie_app/presentation/blocs/search/search_bloc.dart';
import 'package:movie_app/presentation/blocs/search/search_state.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late SearchBloc searchBloc;
  late MockMovieRepository mockRepository;

  const tMovie = Movie(
    id: 101,
    title: 'Inception',
    voteAverage: 8.8,
    voteCount: 35000,
    genreIds: [28, 878],
  );

  final tMovies = [tMovie];

  setUp(() {
    mockRepository = MockMovieRepository();
    searchBloc = SearchBloc(repository: mockRepository);
  });

  tearDown(() {
    searchBloc.close();
  });

  test('initial state should be SearchInitial', () {
    expect(searchBloc.state, equals(const SearchInitial()));
  });

  blocTest<SearchBloc, SearchState>(
    'emits [SearchLoading, SearchLoaded] when query is found',
    build: () {
      when(() => mockRepository.searchMovies('Inception')).thenAnswer((_) async => tMovies);
      return searchBloc;
    },
    act: (bloc) => bloc.add(const QueryChangedEvent('Inception')),
    expect: () => [
      SearchLoading(),
      SearchLoaded(query: 'Inception', results: tMovies),
    ],
  );

  blocTest<SearchBloc, SearchState>(
    'emits [SearchLoading, SearchEmpty] when no movies match the query',
    build: () {
      when(() => mockRepository.searchMovies('NonExistentMovie12345')).thenAnswer((_) async => []);
      return searchBloc;
    },
    act: (bloc) => bloc.add(const QueryChangedEvent('NonExistentMovie12345')),
    expect: () => [
      SearchLoading(),
      const SearchEmpty('NonExistentMovie12345'),
    ],
  );
}
