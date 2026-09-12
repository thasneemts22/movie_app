import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../domain/entities/movie.dart';
import 'cached_image.dart';

class FeaturedBanner extends StatelessWidget {
  final Movie movie;
  final VoidCallback onPlayTap;
  final VoidCallback onInfoTap;
  final VoidCallback onMyListTap;
  final bool isInWatchlist;

  const FeaturedBanner({
    super.key,
    required this.movie,
    required this.onPlayTap,
    required this.onInfoTap,
    required this.onMyListTap,
    this.isInWatchlist = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bannerHeight = screenHeight * 0.52;

    return Stack(
      children: [
        
        Hero(
          tag: 'movie-backdrop-${movie.id}',
          child: CachedImage(
            imagePath: movie.backdropPath ?? movie.posterPath,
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
          left: 20,
          right: 20,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
        
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '#1 TRENDING TODAY',
                      style: AppTypography.labelSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

        
              Text(
                movie.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.displayLarge.copyWith(
                  fontSize: 24,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.8),
                      offset: const Offset(0, 2),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              
              if (movie.overview != null && movie.overview!.isNotEmpty)
                Text(
                  movie.overview!,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                  ),
                ),
              const SizedBox(height: 16),

          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              
                  ElevatedButton.icon(
                    onPressed: onPlayTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 4,
                    ),
                    icon: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 22),
                    label: Text(
                      'Play Trailer',
                      style: AppTypography.button.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

              
                  OutlinedButton.icon(
                    onPressed: onInfoTap,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white, width: 1.5),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    icon: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 18),
                    label: Text(
                      'Details',
                      style: AppTypography.button.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

          
                  IconButton(
                    onPressed: onMyListTap,
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      padding: const EdgeInsets.all(10),
                    ),
                    icon: Icon(
                      isInWatchlist ? Icons.check_circle_rounded : Icons.bookmark_add_outlined,
                      color: isInWatchlist ? AppColors.success : Colors.white,
                      size: 22,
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
}
