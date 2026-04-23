import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const background = Color(0xFFF2F2F7);
  static const surface = Colors.white;
  static const primary = Color(0xFF6E3FD4);
  static const primaryLight = Color(0xFFEDE7FF);
  static const label = Color(0xFF000000);
  static const labelSecondary = Color(0xFF8E8E93);
  static const labelTertiary = Color(0xFFAEAEB2);
  static const separator = Color(0xFFE5E5EA);
  static const amber = Color(0xFFFFCC00);

  static const gradientDark = [Color(0x55000000), Color(0xDD000000)];
}

class AppTextStyles {
  AppTextStyles._();

  static const largeTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.label,
    height: 1.2,
  );

  static const title1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: AppColors.label,
    height: 1.2,
  );

  static const title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    color: AppColors.label,
  );

  static const title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.label,
  );

  static const headline = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.label,
  );

  static const body = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: AppColors.label,
  );

  static const callout = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.label,
  );

  static const subheadline = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.labelSecondary,
    letterSpacing: -0.1,
  );

  static const footnote = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.labelSecondary,
  );

  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.labelTertiary,
    letterSpacing: 0.1,
  );
}

class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double full = 999;
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      surface: AppColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.label,
    ),
  );
}
