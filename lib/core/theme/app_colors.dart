import 'package:flutter/material.dart';

class AppColors {
  // ===============================
  // Neon Chemistry Theme Colors
  // ===============================

  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFF7B61FF);
  static const Color neonPink = Color(0xFFFF2E9A);
  static const Color neonCyan = Color(0xFF00F5D4);

  // ===============================
  // Main Colors
  // ===============================

  static const Color primary = neonBlue;
  static const Color primaryLight = Color(0xFF6CF7FF);
  static const Color primaryDark = Color(0xFF00B8CC);

  static const Color accent = neonPink;

  // ===============================
  // Backgrounds
  // ===============================

  static const Color background = Color(0xFF070B1A);
  static const Color surface = Color(0xFF111827);
  static const Color card = Color(0xFF151D2E);

  // ===============================
  // Text Colors
  // ===============================

  static const Color white = Colors.white;
  static const Color black = Color(0xFF020617);

  static const Color grey = Color(0xFF94A3B8);
  static const Color greyLight = Color(0xFFCBD5E1);

  // ===============================
  // Status Colors
  // ===============================

  static const Color red = Color(0xFFFF4D6D);
  static const Color success = Color(0xFF00FFA3);

  // ===============================
  // Main Neon Gradient
  // ===============================

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      neonBlue,
      neonPurple,
      neonPink,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ===============================
  // Dark Background Gradient
  // ===============================

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [
      Color(0xFF050816),
      Color(0xFF0B1023),
      Color(0xFF111827),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ===============================
  // Overlay
  // ===============================

  static Color get overlay => Colors.black.withOpacity(0.45);

  // ===============================
  // Shadows
  // ===============================

  static BoxShadow neonGlow(Color color) {
    return BoxShadow(
      color: color.withOpacity(0.55),
      blurRadius: 30,
      spreadRadius: 1,
    );
  }

  static BoxShadow softGlow(Color color) {
    return BoxShadow(
      color: color.withOpacity(0.20),
      blurRadius: 18,
      spreadRadius: 1,
      offset: const Offset(0, 8),
    );
  }

  static const BoxShadow shadowDark = BoxShadow(
    color: Colors.black26,
    blurRadius: 16,
    offset: Offset(0, 10),
  );
}