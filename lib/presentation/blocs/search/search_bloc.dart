import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/movie.dart';
import '../../../domain/repositories/movie_repository.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final MovieRepository repository;
  List<Movie> _rawResults = [];
  String _currentQuery = '';

  SearchBloc({required this.repository}) : super(const SearchInitial()) {
    on<QueryChangedEvent>(_onQueryChanged);
    on<FilterByGenreEvent>(_onFilterByGenre);
    on<ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onQueryChanged(
    QueryChangedEvent event,
    Emitter<SearchState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      _rawResults = [];
      _currentQuery = '';
      try {
        final suggestions = await repository.getPopularMovies();
        emit(SearchInitial(suggestions: suggestions));
      } catch (_) {
        emit(const SearchInitial());
      }
      return;
    }

    _currentQuery = query;
    emit(SearchLoading());

    try {
      final results = await repository.searchMovies(query);
      _rawResults = results;

      if (results.isEmpty) {
        emit(SearchEmpty(query));
      } else {
        emit(SearchLoaded(query: query, results: results));
      }
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }

  void _onFilterByGenre(
    FilterByGenreEvent event,
    Emitter<SearchState> emit,
  ) {
    if (_rawResults.isEmpty) return;

    if (event.genreId == -1) {
      
      emit(SearchLoaded(query: _currentQuery, results: _rawResults));
    } else {
      final filtered = _rawResults.where((m) => m.genreIds.contains(event.genreId)).toList();
      if (filtered.isEmpty) {
        emit(SearchEmpty('$_currentQuery (filtered)'));
      } else {
        emit(
          SearchLoaded(
            query: _currentQuery,
            results: filtered,
            selectedGenreId: event.genreId,
          ),
        );
      }
    }
  }

  void _onClearSearch(
    ClearSearchEvent event,
    Emitter<SearchState> emit,
  ) {
    _rawResults = [];
    _currentQuery = '';
    emit(const SearchInitial());
  }
}
