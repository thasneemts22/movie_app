import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../domain/entities/movie.dart';
import '../../blocs/home/home_bloc.dart';
import '../../blocs/home/home_state.dart';
import '../../blocs/watchlist/watchlist_cubit.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/error_view.dart';
import '../../widgets/movie_rail.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/trailer_player_modal.dart';
import '../details/movie_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _navigateToDetail(BuildContext context, Movie movie) {
    Navigator.of(context).push(MovieDetailsScreen.route(movie));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 44,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Center(
            child: Text(
              'N',
              style: AppTypography.displayLarge.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w900,
                fontSize: 32,
              ),
            ),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavHeaderItem('TV Shows', () {}),
            _buildNavHeaderItem('Movies', () {}),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildNavHeaderItem('Categories', () {}),
                const Icon(Icons.arrow_drop_down_rounded, color: Colors.white, size: 20),
              ],
            ),
          ],
        ),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const DashboardShimmer();
          } else if (state is HomeError) {
            return ErrorView(
              message: state.message,
              onRetry: () {
                context.read<HomeBloc>().add(const LoadHomeDataEvent(isRefresh: false));
              },
            );
          } else if (state is HomeLoaded) {
            final bannerMovie = state.featuredMovie;

            return RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.darkSurface,
              onRefresh: () async {
                context.read<HomeBloc>().add(const LoadHomeDataEvent(isRefresh: true));
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                
                    _buildFigmaHeroBanner(context, bannerMovie),
                    const SizedBox(height: 16),

                  
                    _buildPreviewsRail(context, state.trendingMovies),
                    const SizedBox(height: 20),

                
                    _buildContinueWatchingRail(context, state.popularMovies),
                    const SizedBox(height: 20),

                
                    MovieRail(
                      title: 'Popular on Netflix',
                      movies: state.popularMovies,
                      onMovieTap: (movie) => _navigateToDetail(context, movie),
                    ),
                    const SizedBox(height: 16),

            
                    MovieRail(
                      title: 'Trending Now',
                      movies: state.trendingMovies,
                      onMovieTap: (movie) => _navigateToDetail(context, movie),
                    ),
                    const SizedBox(height: 16),

            
                    _buildTop10Rail(context, state.topRatedMovies),
                    const SizedBox(height: 16),

                    
                    BlocBuilder<WatchlistCubit, WatchlistState>(
                      builder: (context, watchlistState) {
                        if (watchlistState.watchlist.isEmpty) return const SizedBox.shrink();
                        return MovieRail(
                          title: 'My List',
                          movies: watchlistState.watchlist,
                          onMovieTap: (movie) => _navigateToDetail(context, movie),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                
                    MovieRail(
                      title: 'African Movies & TV',
                      movies: state.nowPlayingMovies,
                      onMovieTap: (movie) => _navigateToDetail(context, movie),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildNavHeaderItem(String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        title,
        style: AppTypography.titleMedium.copyWith(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildFigmaHeroBanner(BuildContext context, Movie movie) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bannerHeight = screenHeight * 0.54;

    return Stack(
      children: [
        
        Hero(
          tag: 'movie-backdrop-${movie.id}',
          child: CachedImage(
            imagePath: movie.posterPath ?? movie.backdropPath,
            width: double.infinity,
            height: bannerHeight,
            fit: BoxFit.cover,
            isOriginal: true,
          ),
        ),

    
        Container(
          height: bannerHeight,
          decoration: const BoxDecoration(
            gradient: AppColors.heroGradient,
          ),
        ),

      
        Positioned(
          left: 0,
          right: 0,
          bottom: 12,
          child: Column(
            children: [
              
              Text(
                'Steamy  •  Action  •  Drama  •  Thriller',
                style: AppTypography.labelSmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 11,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 14),

          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
              
                  BlocBuilder<WatchlistCubit, WatchlistState>(
                    builder: (context, state) {
                      final isInList = state.isMovieInWatchlist(movie.id);
                      return GestureDetector(
                        onTap: () => context.read<WatchlistCubit>().toggleWatchlist(movie),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isInList ? Icons.check_rounded : Icons.add_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'My List',
                              style: AppTypography.labelSmall.copyWith(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

              
                  ElevatedButton.icon(
                    onPressed: () => TrailerPlayerModal.show(context, movie),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      elevation: 0,
                    ),
                    icon: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 26),
                    label: Text(
                      'Play',
                      style: AppTypography.button.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),

          
                  GestureDetector(
                    onTap: () => _navigateToDetail(context, movie),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Info',
                          style: AppTypography.labelSmall.copyWith(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewsRail(BuildContext context, List<Movie> movies) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Previews',
            style: AppTypography.titleLarge.copyWith(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 105,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 16),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final m = movies[index];
              return GestureDetector(
                onTap: () => _navigateToDetail(context, m),
                child: Container(
                  margin: const EdgeInsets.only(right: 14),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 95,
                        height: 95,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: index % 2 == 0 ? AppColors.primary : Colors.white,
                            width: 2.2,
                          ),
                        ),
                        child: ClipOval(
                          child: CachedImage(
                            imagePath: m.posterPath,
                            width: 95,
                            height: 95,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            m.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelSmall.copyWith(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildContinueWatchingRail(BuildContext context, List<Movie> movies) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Continue Watching for Emenalo',
            style: AppTypography.titleLarge.copyWith(fontSize: 17),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 16),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final m = movies[index];
              return Container(
                width: 115,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CachedImage(
                          imagePath: m.posterPath,
                          width: 115,
                          height: 140,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                        ),
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.black.withValues(alpha: 0.6),
                          child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 22),
                        ),
                      ],
                    ),
            
                    LinearProgressIndicator(
                      value: (index + 2) * 0.22 % 1.0,
                      backgroundColor: AppColors.darkBorder,
                      color: AppColors.primary,
                      minHeight: 3,
                    ),
          
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.info_outline_rounded, color: AppColors.textSecondary, size: 16),
                          Icon(Icons.more_vert_rounded, color: AppColors.textSecondary, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTop10Rail(BuildContext context, List<Movie> movies) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Top 10 in Nigeria Today',
            style: AppTypography.titleLarge.copyWith(fontSize: 17),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 185,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 16),
            itemCount: movies.take(10).length,
            itemBuilder: (context, index) {
              final m = movies[index];
              return GestureDetector(
                onTap: () => _navigateToDetail(context, m),
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
            
                      Text(
                        '${index + 1}',
                        style: AppTypography.displayLarge.copyWith(
                          fontSize: 82,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.0,
                          shadows: [
                            const Shadow(
                              color: AppColors.primary,
                              offset: Offset(-1, 0),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      CachedImage(
                        imagePath: m.posterPath,
                        width: 110,
                        height: 165,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
