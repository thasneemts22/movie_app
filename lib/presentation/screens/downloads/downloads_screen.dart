import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../widgets/cached_image.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: AppColors.textSecondary, size: 20),
            const SizedBox(width: 8),
            Text(
              'Smart Downloads',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              
              Text(
                'Introducing Downloads For You',
                textAlign: TextAlign.center,
                style: AppTypography.displayLarge.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),

        
              Text(
                'We\'ll download a personalized selection of movies and shows for you, so there\'s always something to watch on your device.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 36),

          
              SizedBox(
                width: 250,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    
                    Container(
                      width: 190,
                      height: 190,
                      decoration: const BoxDecoration(
                        color: Color(0xFF424242),
                        shape: BoxShape.circle,
                      ),
                    ),

                  
                    Positioned(
                      left: 20,
                      child: Transform.rotate(
                        angle: -0.26,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: const CachedImage(
                            imagePath: '/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
                            width: 105,
                            height: 145,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

              
                    Positioned(
                      right: 20,
                      child: Transform.rotate(
                        angle: 0.26,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: const CachedImage(
                            imagePath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
                            width: 105,
                            height: 145,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                
                    Positioned(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: const CachedImage(
                          imagePath: '/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
                          width: 115,
                          height: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 44),

            
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Downloads For You setup initiated!',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                        backgroundColor: Color(0xFF242424),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary, 
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'SETUP',
                    style: AppTypography.button.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              
              SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Browsing downloadable titles...',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                        backgroundColor: Color(0xFF242424),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF424242),
                    foregroundColor: Colors.white,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: Text(
                    'Find Something to Download',
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.button.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
