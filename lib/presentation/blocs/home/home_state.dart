import 'package:equatable/equatable.dart';
import '../../../domain/entities/movie.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class LoadHomeDataEvent extends HomeEvent {
  final bool isRefresh;
  const LoadHomeDataEvent({this.isRefresh = false});
  @override
  List<Object?> get props => [isRefresh];
}

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final Movie featuredMovie;
  final List<Movie> trendingMovies;
  final List<Movie> popularMovies;
  final List<Movie> nowPlayingMovies;
  final List<Movie> topRatedMovies;

  const HomeLoaded({
    required this.featuredMovie,
    required this.trendingMovies,
    required this.popularMovies,
    required this.nowPlayingMovies,
    required this.topRatedMovies,
  });

  @override
  List<Object?> get props => [
        featuredMovie,
        trendingMovies,
        popularMovies,
        nowPlayingMovies,
        topRatedMovies,
      ];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
  @override
  List<Object?> get props => [message];
}
