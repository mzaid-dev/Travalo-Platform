import 'package:flutter/material.dart';
import 'package:travalo/app/theme/app_colors.dart';
import 'package:travalo/app/theme/app_text_styles.dart';

class AppTheme {
  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.white,
        error: Colors.redAccent,
        onPrimary: AppColors.white,
        onSecondary: AppColors.primaryDark,
        onSurface: AppColors.primaryDark,
      ),
      
      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        titleTextStyle: AppTextStyles.dashboardLocation.copyWith(color: AppColors.primaryDark),
      ),

      // ElevatedButton Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: AppTextStyles.buttonLarge,
          minimumSize: const Size(double.infinity, 50),
        ),
      ),

      // InputDecoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,

        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        hintStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColors.textSecondary.withValues(alpha: 0.7)),

        labelStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColors.primaryDark),
      ),

      // BottomNavigationBar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.greyInactive,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: AppTextStyles.navbarLabel,
        unselectedLabelStyle: AppTextStyles.navbarLabel,
      ),

      // Typography
      textTheme: _textTheme(AppColors.primaryDark),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.primaryDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: Color(0xFF1E1E1E), // Slightly lighter than primaryDark for contrast
        error: Colors.redAccent,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.white,
      ),

      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
        titleTextStyle: AppTextStyles.dashboardLocation.copyWith(color: AppColors.white),
      ),

      // ElevatedButton Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: AppTextStyles.buttonLarge,
          minimumSize: const Size(double.infinity, 50),
        ),
      ),

      // InputDecoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.primaryDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        hintStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColors.white.withValues(alpha: 0.5)),

        labelStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColors.white),
      ),

      // BottomNavigationBar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryDark,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.greyInactive,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: AppTextStyles.navbarLabel,
        unselectedLabelStyle: AppTextStyles.navbarLabel,
      ),

      // Typography
      textTheme: _textTheme(AppColors.white),
    );
  }

  // Text Theme Helper
  static TextTheme _textTheme(Color textColor) {
    return TextTheme(
      displayLarge: AppTextStyles.splashTitle.copyWith(color: textColor),
      headlineMedium: AppTextStyles.onboardingTitle.copyWith(color: textColor),
      titleLarge: AppTextStyles.authTitle.copyWith(color: textColor),
      bodyLarge: AppTextStyles.onboardingBody.copyWith(color: textColor),
      bodyMedium: AppTextStyles.poppinsRegular.copyWith(color: textColor),
      labelLarge: AppTextStyles.buttonLarge.copyWith(color: AppColors.white),
      labelSmall: AppTextStyles.navbarLabel.copyWith(color: textColor),
    );
  }
}
