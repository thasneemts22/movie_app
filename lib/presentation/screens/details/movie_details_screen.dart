import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/movie.dart';
import '../../blocs/details/details_cubit.dart';
import '../../blocs/watchlist/watchlist_cubit.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/movie_card.dart';
import '../../widgets/trailer_player_modal.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailsScreen({super.key, required this.movie});

  static Route route(Movie movie) {
    return MaterialPageRoute(
      builder: (_) => MovieDetailsScreen(movie: movie),
    );
  }

  void _showTrailerDialog(BuildContext context, Movie movie) {
    TrailerPlayerModal.show(context, movie);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DetailsCubit>()..loadMovieDetails(movie.id),
      child: Scaffold(
        body: BlocBuilder<DetailsCubit, DetailsState>(
          builder: (context, state) {
            final screenHeight = MediaQuery.of(context).size.height;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
              
                SliverAppBar(
                  expandedHeight: screenHeight * 0.42,
                  pinned: true,
                  backgroundColor: AppColors.darkBackground,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CircleAvatar(
                      backgroundColor: Colors.black.withValues(alpha: 0.6),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  actions: [
                    BlocBuilder<WatchlistCubit, WatchlistState>(
                      builder: (context, watchlistState) {
                        final isInWatchlist = watchlistState.isMovieInWatchlist(movie.id);
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: CircleAvatar(
                            backgroundColor: Colors.black.withValues(alpha: 0.6),
                            child: IconButton(
                              icon: Icon(
                                isInWatchlist ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                                color: isInWatchlist ? AppColors.primary : Colors.white,
                                size: 22,
                              ),
                              onPressed: () {
                                context.read<WatchlistCubit>().toggleWatchlist(movie);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isInWatchlist ? 'Removed from My List' : 'Added to My List',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                    ),
                                    duration: const Duration(seconds: 2),
                                    backgroundColor: const Color(0xFF242424),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedImage(
                          imagePath: movie.backdropPath ?? movie.posterPath,
                          fit: BoxFit.cover,
                          isOriginal: true,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: AppColors.heroGradient,
                          ),
                        ),
                  
                        Center(
                          child: GestureDetector(
                            onTap: () => _showTrailerDialog(context, movie),
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.9),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.5),
                                    blurRadius: 20,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 38,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

          
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      
                        Text(
                          movie.title,
                          style: AppTypography.displayLarge.copyWith(fontSize: 24),
                        ),
                        const SizedBox(height: 10),

                
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                    
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.accentGold.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star_rounded, color: AppColors.accentGold, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    Formatters.formatRating(movie.voteAverage),
                                    style: AppTypography.labelSmall.copyWith(
                                      color: AppColors.accentGold,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '(${Formatters.formatVoteCount(movie.voteCount)})',
                                    style: AppTypography.labelSmall.copyWith(
                                      color: AppColors.textSecondary,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                    
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.darkCard,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                Formatters.formatYear(movie.releaseDate),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary),
                              ),
                            ),

                    
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.textMuted),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '4K ULTRA HD',
                                style: AppTypography.labelSmall.copyWith(fontSize: 9, fontWeight: FontWeight.bold),
                              ),
                            ),

                    
                            if (state is DetailsLoaded && state.detail.runtime != null)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.darkCard,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  Formatters.formatRuntime(state.detail.runtime),
                                  style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),

                    
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: ElevatedButton.icon(
                                onPressed: () => _showTrailerDialog(context, movie),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 22),
                                label: Text(
                                  'Watch Trailer',
                                  style: AppTypography.button.copyWith(fontSize: 15),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  context.read<WatchlistCubit>().addDownload(movie);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Movie added to Downloads',
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                      ),
                                      backgroundColor: Color(0xFF242424),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.darkBorder, width: 1.5),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: const Icon(Icons.download_rounded, color: Colors.white, size: 20),
                                label: Text(
                                  'Download',
                                  style: AppTypography.button.copyWith(fontSize: 14, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                
                        Text('Storyline', style: AppTypography.titleLarge.copyWith(fontSize: 18)),
                        const SizedBox(height: 8),
                        Text(
                          movie.overview != null && movie.overview!.isNotEmpty
                              ? movie.overview!
                              : 'No detailed synopsis available for this title.',
                          style: AppTypography.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                    
                        if (state is DetailsLoaded && state.cast.isNotEmpty) ...[
                          Text('Top Cast', style: AppTypography.titleLarge.copyWith(fontSize: 18)),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 130,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: state.cast.length,
                              itemBuilder: (context, index) {
                                final actor = state.cast[index];
                                return Container(
                                  width: 80,
                                  margin: const EdgeInsets.only(right: 12),
                                  child: Column(
                                    children: [
                                      CircleAvatar(
                                        radius: 32,
                                        backgroundColor: AppColors.darkCard,
                                        child: ClipOval(
                                          child: CachedImage(
                                            imagePath: actor.profilePath,
                                            width: 64,
                                            height: 64,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        actor.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: AppTypography.bodyMedium.copyWith(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        actor.character,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: AppTypography.labelSmall.copyWith(fontSize: 10),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],

                  
                        if (state is DetailsLoaded && state.similarMovies.isNotEmpty) ...[
                          Text('More Like This', style: AppTypography.titleLarge.copyWith(fontSize: 18)),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 195,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: state.similarMovies.length,
                              itemBuilder: (context, index) {
                                final simMovie = state.similarMovies[index];
                                return MovieCard(
                                  movie: simMovie,
                                  onTap: () {
                                    Navigator.of(context).push(MovieDetailsScreen.route(simMovie));
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
