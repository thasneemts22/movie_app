import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';

class CachedImage extends StatelessWidget {
  final String? imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool isOriginal;

  const CachedImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.isOriginal = false,
  });

  String? get fullImageUrl {
    if (imagePath == null || imagePath!.trim().isEmpty) return null;
    final cleanPath = imagePath!.trim();
    if (cleanPath.startsWith('http://') || cleanPath.startsWith('https://')) {
      return cleanPath;
    }
    final path = cleanPath.startsWith('/') ? cleanPath : '/$cleanPath';
    final base = isOriginal ? ApiConstants.imageBaseUrlOriginal : ApiConstants.imageBaseUrlW500;
    return '$base$path';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final url = fullImageUrl;

    Widget imageWidget;
    if (url == null) {
      imageWidget = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          gradient: LinearGradient(
            colors: [
              isDark ? const Color(0xFF1E1E28) : const Color(0xFFE5E7EB),
              isDark ? const Color(0xFF2A2938) : const Color(0xFFF3F4F6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.movie_filter_rounded,
            color: isDark ? AppColors.textSecondary : AppColors.textLightSecondary,
            size: 28,
          ),
        ),
      );
    } else {
      imageWidget = CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: isDark ? AppColors.shimmerDarkBase : AppColors.shimmerLightBase,
          highlightColor: isDark ? AppColors.shimmerDarkHighlight : AppColors.shimmerLightHighlight,
          child: Container(
            width: width,
            height: height,
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
          ),
        ),
        errorWidget: (context, url, error) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            gradient: LinearGradient(
              colors: [
                isDark ? const Color(0xFF20202A) : const Color(0xFFE5E7EB),
                isDark ? const Color(0xFF15151E) : const Color(0xFFF3F4F6),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.play_circle_fill_rounded,
              color: AppColors.primary.withValues(alpha: 0.8),
              size: 32,
            ),
          ),
        ),
      );
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}

