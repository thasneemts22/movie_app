import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/movie.dart';
import '../../blocs/upcoming/upcoming_bloc.dart';
import '../../blocs/upcoming/upcoming_state.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/error_view.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/trailer_player_modal.dart';
import '../details/movie_details_screen.dart';

class ComingSoonScreen extends StatefulWidget {
  const ComingSoonScreen({super.key});

  @override
  State<ComingSoonScreen> createState() => _ComingSoonScreenState();
}

class _ComingSoonScreenState extends State<ComingSoonScreen> {
  final ScrollController _scrollController = ScrollController();
  final Set<int> _reminders = {};

  @override
  void initState() {
    super.initState();
    context.read<UpcomingBloc>().add(const LoadUpcomingMoviesEvent());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<UpcomingBloc>().add(LoadMoreUpcomingMoviesEvent());
    }
  }

  void _toggleReminder(Movie movie) {
    setState(() {
      if (_reminders.contains(movie.id)) {
        _reminders.remove(movie.id);
      } else {
        _reminders.add(movie.id);
      }
    });

    final isSet = _reminders.contains(movie.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isSet
              ? 'Reminder set for "${movie.title}" on ${Formatters.formatDate(movie.releaseDate)}'
              : 'Reminder removed for "${movie.title}"',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF242424),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Text(
              'Notifications',
              style: AppTypography.titleLarge.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<UpcomingBloc, UpcomingState>(
        builder: (context, state) {
          if (state is UpcomingLoading) {
            return const UpcomingFeedShimmer();
          } else if (state is UpcomingError) {
            return ErrorView(
              message: state.message,
              onRetry: () => context.read<UpcomingBloc>().add(const LoadUpcomingMoviesEvent(isRefresh: true)),
            );
          } else if (state is UpcomingLoaded) {
            return RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.darkSurface,
              onRefresh: () async {
                context.read<UpcomingBloc>().add(const LoadUpcomingMoviesEvent(isRefresh: true));
              },
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                itemCount: state.movies.length + (state.hasReachedMax ? 0 : 1),
                itemBuilder: (context, index) {
                  if (index >= state.movies.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2.5,
                        ),
                      ),
                    );
                  }

                  final movie = state.movies[index];
                  final isReminded = _reminders.contains(movie.id);

                  return _buildFigmaComingSoonItem(context, movie, isReminded);
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildFigmaComingSoonItem(BuildContext context, Movie movie, bool isReminded) {
    return Container(
      margin: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          GestureDetector(
            onTap: () => TrailerPlayerModal.show(context, movie),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CachedImage(
                  imagePath: movie.backdropPath ?? movie.posterPath,
                  width: double.infinity,
                  height: 205,
                  fit: BoxFit.cover,
                  isOriginal: true,
                ),
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.black.withValues(alpha: 0.6),
                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).push(MovieDetailsScreen.route(movie)),
                    child: Text(
                      movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.displayLarge.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                
                GestureDetector(
                  onTap: () => _toggleReminder(movie),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isReminded ? Icons.notifications_active_rounded : Icons.notifications_none_rounded,
                        color: isReminded ? AppColors.primary : Colors.white,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Remind Me',
                        style: AppTypography.labelSmall.copyWith(
                          color: isReminded ? AppColors.primary : AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

            
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Sharing "${movie.title}" with friends!',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                        backgroundColor: const Color(0xFF242424),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.share_outlined, color: Colors.white, size: 22),
                      const SizedBox(height: 4),
                      Text(
                        'Share',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

        
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Coming ${Formatters.formatReleaseMonthDay(movie.releaseDate)}',
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 6),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              movie.title,
              style: AppTypography.titleMedium.copyWith(fontSize: 15, color: Colors.white),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              movie.overview != null && movie.overview!.isNotEmpty
                  ? movie.overview!
                  : 'An exciting new release arriving soon on Netflix.',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),

    
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Steamy  •  Provocative  •  Psychological  •  Thriller',
              style: AppTypography.labelSmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
