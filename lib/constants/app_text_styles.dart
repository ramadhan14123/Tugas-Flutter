import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Header text styles
  static const TextStyle headerLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textLight,
    letterSpacing: 1.5,
  );
  
  static const TextStyle headerMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textLight,
    letterSpacing: 1.2,
  );
  
  // Body text styles
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textLight,
    letterSpacing: 0.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textLight,
    letterSpacing: 0.3,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textLight,
    letterSpacing: 0.2,
  );
  
  // Accent text styles
  static const TextStyle accent = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.accentOrange,
    letterSpacing: 0.5,
  );
  
  // Button text style
  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textLight,
    letterSpacing: 1.0,
  );
}