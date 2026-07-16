import 'package:book_progress/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3:  true,
      scaffoldBackgroundColor:  AppColors.background,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
      )
    );
  }
}