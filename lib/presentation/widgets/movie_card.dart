import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/movie.dart';
import 'cached_image.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final double width;
  final double height;
  final bool showRating;
  final bool showTitle;

  const MovieCard({
    super.key,
    required this.movie,
    required this.onTap,
    this.width = 130,
    this.height = 195,
    this.showRating = true,
    this.showTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'movie-poster-${movie.id}',
                  child: CachedImage(
                    imagePath: movie.posterPath ?? movie.backdropPath,
                    width: width,
                    height: height,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                if (showRating && movie.voteAverage > 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: AppColors.accentGold,
                            size: 13,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            Formatters.formatRating(movie.voteAverage),
                            style: AppTypography.labelSmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            if (showTitle) ...[
              const SizedBox(height: 6),
              Text(
                movie.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMedium.copyWith(fontSize: 13),
              ),
              if (movie.releaseDate != null)
                Text(
                  Formatters.formatYear(movie.releaseDate),
                  style: AppTypography.labelSmall,
                ),
            ],
          ],
        ),
      ),
    );
  }
}
