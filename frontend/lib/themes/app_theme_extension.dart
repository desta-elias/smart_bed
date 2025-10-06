import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final List<Color> scaffoldGradientColors;

  AppThemeExtension({required this.scaffoldGradientColors});

  @override
  ThemeExtension<AppThemeExtension> copyWith(
      {List<Color>? scaffoldGradientColors}) {
    return AppThemeExtension(
      scaffoldGradientColors:
          scaffoldGradientColors ?? this.scaffoldGradientColors,
    );
  }

  @override
  ThemeExtension<AppThemeExtension> lerp(
      ThemeExtension<AppThemeExtension>? other, double t) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      scaffoldGradientColors: List.generate(
        scaffoldGradientColors.length,
        (i) => Color.lerp(
            scaffoldGradientColors[i], other.scaffoldGradientColors[i], t)!,
      ),
    );
  }
}
