import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../splash/profile_select_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profiles = [
      {'name': 'Emenalo', 'color': const Color(0xFF1F80E5), 'icon': Icons.sentiment_satisfied_alt_rounded},
      {'name': 'Oby', 'color': const Color(0xFFFFA000), 'icon': Icons.sentiment_very_satisfied_rounded},
      {'name': 'Onyeka', 'color': const Color(0xFFE50914), 'icon': Icons.mood_rounded},
      {'name': 'Kids', 'color': const Color(0xFF2E7D32), 'icon': Icons.face_rounded},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
        
            SizedBox(
              height: 90,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ...profiles.map((p) {
                    return Column(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: p['color'] as Color,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(p['icon'] as IconData, color: Colors.white, size: 36),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          p['name'] as String,
                          style: AppTypography.labelSmall.copyWith(color: Colors.white, fontSize: 11),
                        ),
                      ],
                    );
                  }),
              
                  Column(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.textSecondary, width: 1),
                        ),
                        child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Add',
                        style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

      
            Center(
              child: TextButton.icon(
                onPressed: () {
                  Navigator.of(context).push(ProfileSelectScreen.route());
                },
                icon: const Icon(Icons.edit_rounded, color: AppColors.textSecondary, size: 16),
                label: Text(
                  'Manage Profiles',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF191919),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Tell friends about Netflix.',
                        style: AppTypography.titleLarge.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Share this link so your friends can easily join and start watching with you.',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textLightGray,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Terms & Conditions',
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const SizedBox(height: 14),

                  
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            'https://www.netflix.com/invite/88219',
                            style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Invite link copied to clipboard!',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                              ),
                              backgroundColor: Color(0xFF242424),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          elevation: 0,
                        ),
                        child: Text(
                          'Copy Link',
                          style: AppTypography.button.copyWith(color: Colors.black, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSocialShareIcon(Icons.chat_bubble_rounded, const Color(0xFF25D366), 'WhatsApp'),
                      _buildSocialShareIcon(Icons.facebook_rounded, const Color(0xFF1877F2), 'Facebook'),
                      _buildSocialShareIcon(Icons.send_rounded, const Color(0xFF0084FF), 'Messenger'),
                      _buildSocialShareIcon(Icons.more_horiz_rounded, AppColors.textSecondary, 'More'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

          
            Container(
              color: const Color(0xFF121212),
              child: ListTile(
                leading: const Icon(Icons.check_rounded, color: Colors.white, size: 22),
                title: Text(
                  'My List',
                  style: AppTypography.titleMedium.copyWith(fontSize: 15, color: Colors.white),
                ),
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 8),
            const Divider(color: Color(0xFF262626), height: 1),
            const SizedBox(height: 8),

            
            _buildMoreMenuItem('App Settings', () {}),
            _buildMoreMenuItem('Account', () {}),
            _buildMoreMenuItem('Help', () {}),
            _buildMoreMenuItem('Sign Out', () {
              Navigator.of(context).pushReplacement(ProfileSelectScreen.route());
            }),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialShareIcon(IconData icon, Color color, String name) {
    return Column(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: color.withValues(alpha: 0.2),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 4),
        Text(name, style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildMoreMenuItem(String title, VoidCallback onTap) {
    return ListTile(
      dense: true,
      title: Text(
        title,
        style: AppTypography.bodyLarge.copyWith(
          color: AppColors.textLightGray,
          fontSize: 15,
        ),
      ),
      onTap: onTap,
    );
  }
}
