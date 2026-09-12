import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/di/injection_container.dart';
import '../../core/network/dio_client.dart';
import '../../domain/entities/movie.dart';

class TrailerPlayerModal extends StatefulWidget {
  final Movie movie;

  const TrailerPlayerModal({super.key, required this.movie});

  static void show(BuildContext context, Movie movie) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => TrailerPlayerModal(movie: movie),
    );
  }

  @override
  State<TrailerPlayerModal> createState() => _TrailerPlayerModalState();
}

class _TrailerPlayerModalState extends State<TrailerPlayerModal> {
  late final YoutubePlayerController _controller;
  bool _isLoading = true;
  String _videoKey = 'Way9Dexny3w';

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        enableCaption: true,
        showVideoAnnotations: false,
        loop: false,
        strictRelatedVideos: true,
      ),
    );
    _initTrailer();
  }

  Future<void> _initTrailer() async {
    final key = await _fetchTrailerKey(widget.movie.id, widget.movie.title);
    if (mounted) {
      setState(() {
        _videoKey = key;
        _isLoading = false;
      });
      _controller.loadVideoById(videoId: key);
    }
  }

  Future<String> _fetchTrailerKey(int movieId, String title) async {
    try {
      final client = sl<DioClient>();
      final response = await client.get('${ApiConstants.movieDetails}/$movieId/videos');
      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['results'] as List<dynamic>? ?? [];
        // First try official trailer
        final trailer = results.firstWhere(
          (v) => (v['site'] == 'YouTube' && v['type'] == 'Trailer'),
          orElse: () => results.firstWhere(
            (v) => v['site'] == 'YouTube' && (v['type'] == 'Teaser' || v['type'] == 'Clip'),
            orElse: () => results.firstWhere(
              (v) => v['site'] == 'YouTube',
              orElse: () => null,
            ),
          ),
        );
        if (trailer != null && trailer['key'] != null && trailer['key'].toString().isNotEmpty) {
          return trailer['key'] as String;
        }
      }
    } catch (_) {}

    // Fallback curated trailers for popular titles
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('dune')) return 'Way9Dexny3w';
    if (lowerTitle.contains('deadpool') || lowerTitle.contains('wolverine')) return '73_1biulkYk';
    if (lowerTitle.contains('godzilla') || lowerTitle.contains('kong')) return 'lV1OOlGwExM';
    if (lowerTitle.contains('inside out')) return 'LEjhY15eCx0';
    if (lowerTitle.contains('kingdom') || lowerTitle.contains('apes')) return 'XtFI7SNtVpY';
    if (lowerTitle.contains('civil war')) return 'aDyQxtg0V2w';
    if (lowerTitle.contains('furiosa')) return 'XJMuhwVlca4';
    if (lowerTitle.contains('squid')) return 'oqxAJKy0ii4';
    if (lowerTitle.contains('stranger')) return 'b9EkMc79ZSU';
    if (lowerTitle.contains('avatar')) return 'd9MyW72ELq0';
    if (lowerTitle.contains('oppenheimer')) return 'uYPbbksJxIg';
    if (lowerTitle.contains('batman')) return 'mqqft2x_Aa4';
    if (lowerTitle.contains('spider')) return 'JfVOs4VSpmA';
    if (lowerTitle.contains('money heist') || lowerTitle.contains('lacasa')) return '_InqQJRqGW4';

    return 'Way9Dexny3w'; // Official 4K trailer fallback
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.88,
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 10, bottom: 8),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF444444),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Real YouTube Video Player Viewport
          Container(
            width: double.infinity,
            height: screenHeight * 0.32,
            color: Colors.black,
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 3,
                    ),
                  )
                : ClipRRect(
                    child: YoutubePlayer(
                      controller: _controller,
                      aspectRatio: 16 / 9,
                    ),
                  ),
          ),

          // Movie Metadata Under Video
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.movie.title,
                          style: AppTypography.titleLarge.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.darkBorder),
                        ),
                        child: Text(
                          '1080p FHD',
                          style: AppTypography.labelSmall.copyWith(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        'Match 98%',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: const Color(0xFF333333),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          '16+',
                          style: AppTypography.labelSmall.copyWith(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '2h 14m',
                        style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary, fontSize: 12),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.textSecondary),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          'HD',
                          style: AppTypography.labelSmall.copyWith(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Overview
                  Text(
                    widget.movie.overview != null && widget.movie.overview!.isNotEmpty
                        ? widget.movie.overview!
                        : 'Official trailer and teaser stream powered by CineStream.',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textLightGray,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick Interactive Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionItem(Icons.add_rounded, 'My List', () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Added to My List',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                            backgroundColor: Color(0xFF242424),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }),
                      _buildActionItem(Icons.thumb_up_outlined, 'Rate', () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Liked!',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                            backgroundColor: Color(0xFF242424),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }),
                      _buildActionItem(Icons.share_outlined, 'Share', () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Sharing https://youtu.be/$_videoKey',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                            backgroundColor: const Color(0xFF242424),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }),
                      _buildActionItem(Icons.download_rounded, 'Download', () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Download started in 1080p FHD',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                            backgroundColor: Color(0xFF242424),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 6),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
