import 'package:get_it/get_it.dart';
import '../network/dio_client.dart';
import '../../data/datasources/mock_local_data_source.dart';
import '../../data/datasources/tmdb_remote_data_source.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/repositories/movie_repository.dart';
import '../theme/theme_cubit.dart';
import '../../presentation/blocs/home/home_bloc.dart';
import '../../presentation/blocs/search/search_bloc.dart';
import '../../presentation/blocs/upcoming/upcoming_bloc.dart';
import '../../presentation/blocs/details/details_cubit.dart';
import '../../presentation/blocs/watchlist/watchlist_cubit.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  
  sl.registerLazySingleton<DioClient>(() => DioClient());

  
  sl.registerLazySingleton<MockLocalDataSource>(() => MockLocalDataSource());
  sl.registerLazySingleton<TmdbRemoteDataSource>(
    () => TmdbRemoteDataSourceImpl(
      client: sl<DioClient>(),
      mockDataSource: sl<MockLocalDataSource>(),
    ),
  );

  
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(remoteDataSource: sl<TmdbRemoteDataSource>()),
  );

  
  sl.registerFactory<HomeBloc>(() => HomeBloc(repository: sl<MovieRepository>()));
  sl.registerFactory<SearchBloc>(() => SearchBloc(repository: sl<MovieRepository>()));
  sl.registerFactory<UpcomingBloc>(() => UpcomingBloc(repository: sl<MovieRepository>()));
  sl.registerFactory<DetailsCubit>(() => DetailsCubit(repository: sl<MovieRepository>()));
  sl.registerLazySingleton<WatchlistCubit>(() => WatchlistCubit(mockDataSource: sl<MockLocalDataSource>()));
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
