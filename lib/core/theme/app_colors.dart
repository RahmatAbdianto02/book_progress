import 'package:flutter/material.dart';

class AppColors {
  //Ini adalah private constructor.
  //Artinya kita tidak ingin ada objek AppColors.
  AppColors. _();

  //Primary
  static const Color primary = Color(0xFF7BAE7F);

  //background
  static const Color background = Color(0xFFFAFAF7);
  static const Color surface = Colors.white;

  //Text
  static const Color textPrimary = Color(0xFF222222);
  static const Color textSecondary = Color(0xFF666666);

  //border
  static const Color divider = Color(0xFFE8E8E8);

  //status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Colors.red;

  static const Color warning = Color(0xFFFF9800);
  
}