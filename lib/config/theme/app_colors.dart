import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette - Deep Luxury
  static const Color primaryDark = Color(0xFF1A1B2E);
  static const Color primaryMedium = Color(0xFF252745);
  static const Color primaryLight = Color(0xFF2D305A);

  // Accent Colors
  static const Color accentBlue = Color(0xFF6C63FF);
  static const Color accentCyan = Color(0xFF00D4AA);
  static const Color accentGold = Color(0xFFFFD700);
  static const Color accentPink = Color(0xFFFF6B9D);
  static const Color accentOrange = Color(0xFFFF8C42);

  // Gradient Colors
  static const Color gradientStart = Color(0xFF6C63FF);
  static const Color gradientEnd = Color(0xFF00D4AA);

  // Surface Colors
  static const Color surface = Color(0xFF1E2040);
  static const Color surfaceLight = Color(0xFF2A2D55);
  static const Color surfaceCard = Color(0xFF252850);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B3D6);
  static const Color textTertiary = Color(0xFF6B6F9A);

  // Status Colors
  static const Color success = Color(0xFF00D4AA);
  static const Color warning = Color(0xFFFFB946);
  static const Color error = Color(0xFFFF5B5B);
  static const Color info = Color(0xFF5B9BFF);

  // Tooth Condition Colors
  static const Color toothHealthy = Color(0xFF00D4AA);
  static const Color toothCavity = Color(0xFFFF5B5B);
  static const Color toothFilling = Color(0xFF5B9BFF);
  static const Color toothCrown = Color(0xFFFFD700);
  static const Color toothExtracted = Color(0xFF6B6F9A);
  static const Color toothRootCanal = Color(0xFFFF8C42);
  static const Color toothImplant = Color(0xFFE040FB);
  static const Color toothBraces = Color(0xFF40C4FF);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2A2D55),
      Color(0xFF1E2040),
    ],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFD700),
      Color(0xFFFF8C42),
    ],
  );

  static LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.white.withOpacity(0.15),
      Colors.white.withOpacity(0.05),
    ],
  );
}