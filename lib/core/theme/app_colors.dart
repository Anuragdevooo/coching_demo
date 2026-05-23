import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color brandPrimary = Color(0xFF5B6CFF);
  static const Color brandSecondary = Color(0xFF8E5BFF);
  static const Color brandAccent = Color(0xFF00C2A8);

  static const Color lightBackground = Color(0xFFF6F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF0E1116);
  static const Color lightTextSecondary = Color(0xFF6A7180);
  static const Color lightBorder = Color(0xFFE4E7EE);

  static const Color darkBackground = Color(0xFF0B0E14);
  static const Color darkSurface = Color(0xFF131720);
  static const Color darkTextPrimary = Color(0xFFF2F4F8);
  static const Color darkTextSecondary = Color(0xFF9098A8);
  static const Color darkBorder = Color(0xFF222836);

  static const Color success = Color(0xFF1FBF75);
  static const Color error = Color(0xFFEB5757);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandPrimary, brandSecondary],
  );

  static const LinearGradient lightBackdrop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEDF1FF), Color(0xFFF6F7FB)],
  );

  static const LinearGradient darkBackdrop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF12172A), Color(0xFF0B0E14)],
  );
}
