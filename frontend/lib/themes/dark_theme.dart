import 'package:flutter/material.dart';
import 'package:frontend/themes/app_theme_extension.dart';

ThemeData darkmode = ThemeData(
  colorScheme: ColorScheme.dark(
    surface: Color(0xFF1E1E2E), // card / container background
    primary: Color(0xFF00BFFF), // main accent color
    secondary: Color(0xFF6495ED), // secondary accent
    onPrimary: Colors.black, // text/icons on primary
    onSurface: Color(0xFFB0C4DE), // text/icons on surface
  ),
  scaffoldBackgroundColor: Colors.transparent,
  cardColor: Color(0xFF2C2C3E),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF1A1A2E),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFE0E0E0)),
    bodyMedium: TextStyle(color: Color(0xFFB0B0B0)),
  ),
  extensions: <ThemeExtension<dynamic>>[
    AppThemeExtension(
      scaffoldGradientColors: [
        Color(0xFF121212),
        Color(0xFF1E1E2E),
        Color(0xFF2C2C3E),
      ],
    ),
  ],
);
