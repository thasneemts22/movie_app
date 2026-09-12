import 'package:flutter/material.dart';

class AppColors {
  
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1A1A1A);
  static const Color darkCardHover = Color(0xFF2B2B2B);
  static const Color darkBorder = Color(0xFF262626);

  
  static const Color primary = Color(0xFFE50914);
  static const Color primaryHover = Color(0xFFB81D24);
  static const Color secondary = Color(0xFF0071EB);
  static const Color accentGold = Color(0xFFFFB800);

  
  static const Color profileBlue = Color(0xFF1F80E5);
  static const Color profileYellow = Color(0xFFFFA000);
  static const Color profileRed = Color(0xFFE50914);
  static const Color profileGreen = Color(0xFF2E7D32);

  
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8C8C8C);
  static const Color textLightGray = Color(0xFFC4C4C4);
  static const Color textMuted = Color(0xFF6E6E6E);

  
  static const Color success = Color(0xFF2ED573);
  static const Color error = Color(0xFFE50914);

  
  static const Color shimmerDarkBase = Color(0xFF1A1A1A);
  static const Color shimmerDarkHighlight = Color(0xFF2A2A2A);

  
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF0F2F5);
  static const Color lightBorder = Color(0xFFE4E7EC);
  static const Color textLightPrimary = Color(0xFF14141E);
  static const Color textLightSecondary = Color(0xFF5C5E6E);
  static const Color shimmerLightBase = Color(0xFFE5E7EB);
  static const Color shimmerLightHighlight = Color(0xFFF3F4F6);

  
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Color(0x80000000),
      Color(0xFF000000),
    ],
    stops: [0.0, 0.6, 1.0],
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Color(0xCC000000),
    ],
    stops: [0.4, 1.0],
  );
}
