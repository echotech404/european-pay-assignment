import 'package:flutter/material.dart';

/// Central place for all colors used across the app.
/// Keeping colors here means if the brand palette ever changes,
/// you only need to update it in one spot.
class AppColors {
  AppColors._(); // prevents creating instances of this class

  static const Color primaryNavy = Color(0xFF29325E);
  static const Color accentRed = Color(0xFFB3333E);
  static const Color backgroundLight = Color(0xFFF9F9FB);

  static const Color textPrimary = Color(0xFF1C1E26);
  static const Color textSecondary = Color(0xFF8A8D9F);

  static const Color error = accentRed;

  static const Color inputFill = Color(0xFFF1F2F6);
  static const Color divider = Color(0xFFE3E4EA);
  static const Color disabled = Color(0xFFC7C9D6);

  // Extra colors used on the Home / QR / Transaction / Profile screens.
  static const Color accentGreen = Color(0xFF2E9E5B); // credits, "cashback" banner
  static const Color accentYellow = Color(0xFFF6C453); // "no bank linked" / deals banners
  static const Color accentPink = Color(0xFFF6D7DA); // payment-success background
  static const Color cardShadow = Color(0x14000000);
}
