import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppColorSchemes {
  static ColorScheme get light => ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryLight,
    onPrimaryContainer: AppColors.primary,
    secondary: AppColors.secondary,
    secondaryContainer: AppColors.secondaryLight,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textSecondary,
    surfaceContainerLowest: AppColors.surfaceCard,
    surfaceContainerLow: AppColors.surfaceCard,
    surfaceContainer: AppColors.surfaceCard,
    surfaceContainerHigh: AppColors.surfaceMuted,
    surfaceContainerHighest: AppColors.surfaceMuted,
    outline: AppColors.outline,
    outlineVariant: AppColors.outline,
    error: AppColors.error,
    errorContainer: AppColors.errorLight,
  );

  static ColorScheme get dark => ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkOnPrimary,
    primaryContainer: AppColors.darkPrimaryContainer,
    onPrimaryContainer: AppColors.darkOnPrimaryContainer,
    secondary: AppColors.darkSecondary,
    onSecondary: AppColors.darkOnSecondary,
    secondaryContainer: AppColors.darkSecondaryContainer,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkTextPrimary,
    onSurfaceVariant: AppColors.darkTextSecondary,
    surfaceContainerLowest: AppColors.darkSurface,
    surfaceContainerLow: AppColors.darkSurfaceCard,
    surfaceContainer: AppColors.darkSurfaceCard,
    surfaceContainerHigh: AppColors.darkSurfaceMuted,
    surfaceContainerHighest: AppColors.darkSurfaceMuted,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkOutline,
    error: AppColors.darkError,
    errorContainer: AppColors.darkErrorContainer,
  );
}
