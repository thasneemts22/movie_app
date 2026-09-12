import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/movie_repository.dart';
import 'upcoming_state.dart';

class UpcomingBloc extends Bloc<UpcomingEvent, UpcomingState> {
  final MovieRepository repository;

  UpcomingBloc({required this.repository}) : super(UpcomingInitial()) {
    on<LoadUpcomingMoviesEvent>(_onLoadUpcoming);
    on<LoadMoreUpcomingMoviesEvent>(_onLoadMoreUpcoming);
  }

  Future<void> _onLoadUpcoming(
    LoadUpcomingMoviesEvent event,
    Emitter<UpcomingState> emit,
  ) async {
    if (!event.isRefresh) {
      emit(UpcomingLoading());
    }

    try {
      final movies = await repository.getUpcomingMovies(page: 1);
      emit(
        UpcomingLoaded(
          movies: movies,
          hasReachedMax: movies.length < 10,
          currentPage: 1,
        ),
      );
    } catch (e) {
      emit(UpcomingError(e.toString()));
    }
  }

  Future<void> _onLoadMoreUpcoming(
    LoadMoreUpcomingMoviesEvent event,
    Emitter<UpcomingState> emit,
  ) async {
    if (state is! UpcomingLoaded) return;
    final currentState = state as UpcomingLoaded;
    if (currentState.hasReachedMax) return;

    try {
      final nextPage = currentState.currentPage + 1;
      final newMovies = await repository.getUpcomingMovies(page: nextPage);

      if (newMovies.isEmpty) {
        emit(currentState.copyWith(hasReachedMax: true));
      } else {
        emit(
          currentState.copyWith(
            movies: [...currentState.movies, ...newMovies],
            hasReachedMax: newMovies.length < 5,
            currentPage: nextPage,
          ),
        );
      }
    } catch (_) {
      
    }
  }
}
