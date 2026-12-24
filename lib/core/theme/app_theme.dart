import 'package:flutter/material.dart';

import 'app_color_schemes.dart';
import 'app_colors.dart';
import 'app_component_themes.dart';

abstract final class AppTheme {
  static ThemeData get light => _buildTheme(
    colorScheme: AppColorSchemes.light,
    cardColor: AppColors.surfaceCard,
    outlineColor: AppColors.outline,
    navColor: AppColors.surfaceCard,
  );

  static ThemeData get dark => _buildTheme(
    colorScheme: AppColorSchemes.dark,
    cardColor: AppColors.darkSurfaceCard,
    outlineColor: AppColors.darkOutline,
    navColor: AppColors.darkNavSurface,
  );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color cardColor,
    required Color outlineColor,
    required Color navColor,
  }) {
    final borderlessInput = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    );
    final menuShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    final menuStyle = TextStyle(color: colorScheme.onSurface, fontSize: 15);
    final inputDecoration = InputDecorationTheme(
      filled: true,
      fillColor: cardColor,
      hintStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      border: borderlessInput,
      enabledBorder: borderlessInput,
      focusedBorder: borderlessInput.copyWith(
        borderSide: BorderSide(color: colorScheme.primary, width: 1.2),
      ),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      tabBarTheme: AppComponentThemes.tabBar(colorScheme),
      chipTheme: AppComponentThemes.chip(colorScheme, cardColor),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        shape: const StadiumBorder(),
      ),
      dividerTheme: DividerThemeData(color: outlineColor, thickness: 1),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardColor,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      inputDecorationTheme: inputDecoration,
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: menuStyle,
        inputDecorationTheme: inputDecoration,
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            colorScheme.surfaceContainerHigh,
          ),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(4),
          maximumSize: const WidgetStatePropertyAll(Size.fromHeight(320)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          ),
          shape: WidgetStatePropertyAll(menuShape),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        menuPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        textStyle: menuStyle,
        labelTextStyle: WidgetStatePropertyAll(menuStyle),
        shape: menuShape,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          side: BorderSide(color: outlineColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      navigationBarTheme: AppComponentThemes.navigationBar(
        colorScheme,
        navColor,
      ),
    );
  }
}
