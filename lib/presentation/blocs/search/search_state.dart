import 'package:equatable/equatable.dart';
import '../../../domain/entities/movie.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object?> get props => [];
}

class QueryChangedEvent extends SearchEvent {
  final String query;
  const QueryChangedEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class FilterByGenreEvent extends SearchEvent {
  final int genreId;
  const FilterByGenreEvent(this.genreId);
  @override
  List<Object?> get props => [genreId];
}

class ClearSearchEvent extends SearchEvent {}

abstract class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {
  final List<Movie> suggestions;
  const SearchInitial({this.suggestions = const []});
  @override
  List<Object?> get props => [suggestions];
}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final String query;
  final List<Movie> results;
  final int? selectedGenreId;

  const SearchLoaded({
    required this.query,
    required this.results,
    this.selectedGenreId,
  });

  @override
  List<Object?> get props => [query, results, selectedGenreId];
}

class SearchEmpty extends SearchState {
  final String query;
  const SearchEmpty(this.query);
  @override
  List<Object?> get props => [query];
}

class SearchError extends SearchState {
  final String message;
  const SearchError(this.message);
  @override
  List<Object?> get props => [message];
}
