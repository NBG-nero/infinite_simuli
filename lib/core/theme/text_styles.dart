import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTextStyles {
  static const TextStyle overlayText = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.bold,
    fontSize: 32,
  );

  static const TextStyle heading = TextStyle(
    color: AppColors.secondary,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle body = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 16,
  );
}
