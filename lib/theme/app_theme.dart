import 'package:flutter/material.dart';

/// App theme — preserves the original purple identity.
class AppTheme {
  AppTheme._();

  static const Color primary = Colors.purple;
  static const Color homeBackground = Color(0xFFF3E5F5);

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        useMaterial3: true,
      );
}

/// Darkens a color (moved from the original game_page.dart extension).
extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark =
        hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}
