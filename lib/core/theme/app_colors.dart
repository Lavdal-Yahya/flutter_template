import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF088eee);
  static const Color primaryLight = Color(0xFFdff1ff);
  static const Color primaryDark = Color(0xFF0066bb);
  
  // Secondary Colors
  static const Color secondary = Color(0xFFffffff);
  static const Color secondaryLight = Color(0xFFf8f9fa);
  static const Color secondaryDark = Color(0xFFe9ecef);
  
  // Accent Colors
  static const Color accent = Color(0xFF088eee);
  static const Color accentLight = Color(0xFF4db3f0);
  static const Color accentDark = Color(0xFF0066bb);
  
  // Background Colors
  static const Color background = Color(0xFFdff1ff);
  static const Color surface = Color(0xFFffffff);
  static const Color surfaceVariant = Color(0xFFf8f9fa);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212529);
  static const Color textSecondary = Color(0xFF373737);
  static const Color textTertiary = Color(0xFF6c757d);
  static const Color textOnPrimary = Color(0xFFffffff);
  
  // Status Colors
  static const Color success = Color(0xFF28a745);
  static const Color warning = Color(0xFFffc107);
  static const Color error = Color(0xFFdc3545);
  static const Color info = Color(0xFF17a2b8);
  
  // Utility Colors
  static const Color transparent = Color(0x00FFFFFF);
  static const Color shadow = Color(0x1A000000);
  static const Color divider = Color(0xFFe9ecef);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
