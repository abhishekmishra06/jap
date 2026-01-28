import 'package:flutter/material.dart';

class AppColors {
  // Gradient Colors
  static const purpleDark = Color(0xFF6B3FA0);
  static const purpleLight = Color(0xFF9B7EBD);
  static const pinkDark = Color(0xFFE06B9F);
  static const pinkLight = Color(0xFFFFB3D9);
  static const blueDark = Color(0xFF4A7C9F);
  static const blueLight = Color(0xFF87CEEB);
  
  // Primary Gradients
  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purpleDark, pinkDark, blueDark],
  );
  
  static const lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purpleLight, pinkLight, blueLight],
  );
  
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x40FFFFFF),
      Color(0x20FFFFFF),
    ],
  );
  
  // Dark Theme Colors
  static const darkBackground = Color(0xFF0F0F1E);
  static const darkSurface = Color(0xFF1A1A2E);
  static const darkCard = Color(0xFF252541);
  static const darkText = Color(0xFFF0F0F0);
  static const darkTextSecondary = Color(0xFFB0B0C0);
  
  // Light Theme Colors
  static const lightBackground = Color(0xFFFAF8FF);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightCard = Color(0xFFF5F5FF);
  static const lightText = Color(0xFF1A1A2E);
  static const lightTextSecondary = Color(0xFF6B6B80);
  
  // Accent Colors
  static const accentPurple = Color(0xFF8B5CF6);
  static const accentPink = Color(0xFFEC4899);
  static const accentBlue = Color(0xFF3B82F6);
  static const accentGreen = Color(0xFF10B981);
  static const accentYellow = Color(0xFFFBBF24);
  
  // Status Colors
  static const success = Color(0xFF10B981);
  static const error = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF3B82F6);
}
