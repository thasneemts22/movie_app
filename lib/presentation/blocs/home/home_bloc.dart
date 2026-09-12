import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/movie_repository.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (!event.isRefresh) {
      emit(HomeLoading());
    }

    try {
      final results = await Future.wait([
        repository.getTrendingMovies(),
        repository.getPopularMovies(),
        repository.getNowPlayingMovies(),
        repository.getTopRatedMovies(),
      ]);

      final trending = results[0];
      final popular = results[1];
      final nowPlaying = results[2];
      final topRated = results[3];

      if (trending.isEmpty && popular.isEmpty) {
        emit(const HomeError('No movie data available. Please check network.'));
        return;
      }

      final featured = trending.isNotEmpty ? trending.first : popular.first;

      emit(
        HomeLoaded(
          featuredMovie: featured,
          trendingMovies: trending,
          popularMovies: popular,
          nowPlayingMovies: nowPlaying,
          topRatedMovies: topRated,
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
