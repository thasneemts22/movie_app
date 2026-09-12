import 'package:equatable/equatable.dart';
import '../../../domain/entities/movie.dart';

abstract class UpcomingEvent extends Equatable {
  const UpcomingEvent();
  @override
  List<Object?> get props => [];
}

class LoadUpcomingMoviesEvent extends UpcomingEvent {
  final bool isRefresh;
  const LoadUpcomingMoviesEvent({this.isRefresh = false});
  @override
  List<Object?> get props => [isRefresh];
}

class LoadMoreUpcomingMoviesEvent extends UpcomingEvent {}

abstract class UpcomingState extends Equatable {
  const UpcomingState();
  @override
  List<Object?> get props => [];
}

class UpcomingInitial extends UpcomingState {}

class UpcomingLoading extends UpcomingState {}

class UpcomingLoaded extends UpcomingState {
  final List<Movie> movies;
  final bool hasReachedMax;
  final int currentPage;

  const UpcomingLoaded({
    required this.movies,
    this.hasReachedMax = false,
    this.currentPage = 1,
  });

  UpcomingLoaded copyWith({
    List<Movie>? movies,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return UpcomingLoaded(
      movies: movies ?? this.movies,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [movies, hasReachedMax, currentPage];
}

class UpcomingError extends UpcomingState {
  final String message;
  const UpcomingError(this.message);
  @override
  List<Object?> get props => [message];
}
