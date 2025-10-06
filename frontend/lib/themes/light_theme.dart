import 'package:flutter/material.dart';
import 'package:frontend/themes/app_theme_extension.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: Colors.grey.shade100,
    primary: Color.fromARGB(255, 0, 174, 255),
    secondary: Color.fromARGB(255, 110, 171, 250),
    onPrimary: Colors.white,
    onSurface: Color.fromARGB(255, 144, 243, 254),
  ),
  scaffoldBackgroundColor: Colors.transparent,
  cardColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Color.fromARGB(255, 226, 226, 226),
    elevation: 0,
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Color.fromARGB(255, 31, 20, 17)),
    bodyMedium: TextStyle(color: Color.fromARGB(255, 26, 21, 19)),
  ),
  extensions: <ThemeExtension<dynamic>>[
    AppThemeExtension(
      scaffoldGradientColors: [
        Color(0xFFFFF3E0),
        Color(0xFFFFE0B2),
        Color(0xFFFFCC80),
      ],
    ),
  ],
);
