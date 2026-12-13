import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract final class AppTheme {
  static const Color background = Color(0xFF000000);
  static const Color accentBlue = Color(0xFF4DA3FF);
  static const Color accentEmerald = Color(0xFF34D399);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color secondaryText = Color(0xFFB3B3B3);

  static ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      surface: background,
      onSurface: primaryText,
      primary: accentBlue,
      secondary: accentEmerald,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: colorScheme,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w600,
          letterSpacing: 6,
          color: primaryText,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          height: 1.5,
          fontWeight: FontWeight.w400,
          color: secondaryText,
        ),
      ),
    );
  }

  static const SystemUiOverlayStyle systemUiOverlay = SystemUiOverlayStyle(
    statusBarColor: background,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: background,
    systemNavigationBarIconBrightness: Brightness.light,
  );
}
