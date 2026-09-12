import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/cast.dart';
import '../../../domain/entities/movie.dart';
import '../../../domain/entities/movie_detail.dart';
import '../../../domain/repositories/movie_repository.dart';

abstract class DetailsState extends Equatable {
  const DetailsState();
  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final MovieDetail detail;
  final List<CastMember> cast;
  final List<Movie> similarMovies;

  const DetailsLoaded({
    required this.detail,
    required this.cast,
    required this.similarMovies,
  });

  @override
  List<Object?> get props => [detail, cast, similarMovies];
}

class DetailsError extends DetailsState {
  final String message;
  const DetailsError(this.message);
  @override
  List<Object?> get props => [message];
}

class DetailsCubit extends Cubit<DetailsState> {
  final MovieRepository repository;

  DetailsCubit({required this.repository}) : super(DetailsInitial());

  Future<void> loadMovieDetails(int movieId) async {
    emit(DetailsLoading());
    try {
      final results = await Future.wait([
        repository.getMovieDetails(movieId),
        repository.getMovieCast(movieId),
        repository.getSimilarMovies(movieId),
      ]);

      emit(
        DetailsLoaded(
          detail: results[0] as MovieDetail,
          cast: results[1] as List<CastMember>,
          similarMovies: results[2] as List<Movie>,
        ),
      );
    } catch (e) {
      emit(DetailsError(e.toString()));
    }
  }
}
