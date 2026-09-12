import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/datasources/mock_local_data_source.dart';
import '../../../domain/entities/movie.dart';

class WatchlistState extends Equatable {
  final List<Movie> watchlist;
  final List<MockDownloadedItem> downloads;

  const WatchlistState({
    this.watchlist = const [],
    this.downloads = const [],
  });

  WatchlistState copyWith({
    List<Movie>? watchlist,
    List<MockDownloadedItem>? downloads,
  }) {
    return WatchlistState(
      watchlist: watchlist ?? this.watchlist,
      downloads: downloads ?? this.downloads,
    );
  }

  bool isMovieInWatchlist(int movieId) {
    return watchlist.any((m) => m.id == movieId);
  }

  @override
  List<Object?> get props => [watchlist, downloads];
}

class WatchlistCubit extends Cubit<WatchlistState> {
  final MockLocalDataSource mockDataSource;

  WatchlistCubit({MockLocalDataSource? mockDataSource})
      : mockDataSource = mockDataSource ?? MockLocalDataSource(),
        super(const WatchlistState()) {
    _initDefaults();
  }

  void _initDefaults() {
    final defaultDownloads = mockDataSource.getMockDownloads();
    final defaultWatchlist = mockDataSource.getMockTrendingMovies().take(3).toList();
    emit(WatchlistState(watchlist: defaultWatchlist, downloads: defaultDownloads));
  }

  void toggleWatchlist(Movie movie) {
    final currentList = List<Movie>.from(state.watchlist);
    final existsIndex = currentList.indexWhere((m) => m.id == movie.id);

    if (existsIndex >= 0) {
      currentList.removeAt(existsIndex);
    } else {
      currentList.add(movie);
    }

    emit(state.copyWith(watchlist: currentList));
  }

  void removeDownload(int id) {
    final updated = state.downloads.where((d) => d.id != id).toList();
    emit(state.copyWith(downloads: updated));
  }

  void addDownload(Movie movie) {
    if (state.downloads.any((d) => d.id == movie.id)) return;
    final newItem = MockDownloadedItem(
      id: movie.id,
      title: movie.title,
      posterPath: movie.posterPath ?? '',
      fileSize: '1.6 GB',
      quality: '1080p FHD',
      progress: 1.0,
      downloadDate: 'Just now',
    );
    emit(state.copyWith(downloads: [newItem, ...state.downloads]));
  }
}
