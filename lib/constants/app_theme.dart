import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';
 
/// Centralized Material 3 theme for ShopWave.
///
/// This only defines *visual* defaults (colors, typography, shapes, spacing).
/// It intentionally does not touch any business logic, routing or state.
class AppTheme {
  const AppTheme._();
 
  static ThemeData get light {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: GlobalVariables.secondaryColor,
      brightness: Brightness.light,
    ).copyWith(
      primary: GlobalVariables.secondaryColor,
      onPrimary: Colors.white,
      surface: GlobalVariables.surfaceColor,
      onSurface: GlobalVariables.textPrimary,
      error: GlobalVariables.errorColor,
    );
 
    final TextTheme textTheme = _buildTextTheme(
      Typography.material2021(colorScheme: scheme).black,
    );
 
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GlobalVariables.backgroundColor,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarThemeData(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: GlobalVariables.backgroundColor,
        surfaceTintColor: Colors.transparent,
        foregroundColor: GlobalVariables.textPrimary,
        centerTitle: false,
        iconTheme: const IconThemeData(color: GlobalVariables.textPrimary),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: GlobalVariables.textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: GlobalVariables.secondaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: GlobalVariables.borderColor,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GlobalVariables.textPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: const BorderSide(color: GlobalVariables.borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: GlobalVariables.secondaryColor,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GlobalVariables.fieldFillColor,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: const TextStyle(color: GlobalVariables.textSecondary),
        prefixIconColor: GlobalVariables.textSecondary,
        suffixIconColor: GlobalVariables.textSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          borderSide: const BorderSide(
            color: GlobalVariables.secondaryColor,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          borderSide: const BorderSide(color: GlobalVariables.errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          borderSide:
              const BorderSide(color: GlobalVariables.errorColor, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: GlobalVariables.surfaceColor,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
          side: const BorderSide(color: GlobalVariables.borderColor),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: GlobalVariables.fieldFillColor,
        selectedColor: GlobalVariables.secondaryColor,
        checkmarkColor: Colors.white,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          color: GlobalVariables.textPrimary,
        ),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusPill),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: GlobalVariables.borderColor,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: GlobalVariables.textPrimary,
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: GlobalVariables.secondaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: GlobalVariables.surfaceColor,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: GlobalVariables.secondaryColor,
      ),
    );
  }
 
  static TextTheme _buildTextTheme(TextTheme base) {
    return base.copyWith(
      headlineMedium: base.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: GlobalVariables.textPrimary,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: GlobalVariables.textPrimary,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: GlobalVariables.textPrimary,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: GlobalVariables.textPrimary,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: GlobalVariables.textPrimary,
      ),
      bodyLarge: base.bodyLarge?.copyWith(color: GlobalVariables.textPrimary),
      bodyMedium:
          base.bodyMedium?.copyWith(color: GlobalVariables.textSecondary),
      labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}