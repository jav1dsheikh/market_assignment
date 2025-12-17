import 'package:flutter/material.dart';

class AppColors {
  // Base Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color deepPurple = Color(0xFF2C2354);
  
  // Opacity Variants
  static const Color black87 = Colors.black87;
  static const Color black26 = Colors.black26;
  static const Color black12 = Colors.black12;

  // Semantic Colors
  static const Color cardBackground = white;
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color border = Color(0xFFE0E0E0);
  
  // Greens
  static const Color green = Color(0xFF295139);
  static const Color greenLight = Color(0xFFF1F9F1);
  static const Color greenDark = Color(0xFF1B5E20);
  static const Color greenGraphMedium = Color(0xFF5B9A74);
  static const Color greenGraphDark = Color(0xFF437A61);

  // Greys
  static const Color grey = Colors.grey;
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey100 = Color(0xFFF0F0F0);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color buttonBackground = Color(0xFFF0F2F5);

  // Banner Gradients
  static const Color bannerGradient1 = Color(0xFF6447A8);
  static const Color bannerGradient2 = Color(0xFF7863BA);
  static const Color bannerGradient3 = Color(0xFFF6F4F9);
  
  static BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withAlpha(13),
    blurRadius: 20,
    offset: const Offset(0, 10),
  );
}
