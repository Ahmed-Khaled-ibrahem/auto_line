import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    fontFamily: "IBMPlexSansArabic",
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0066CC),
      brightness: Brightness.light,
    ),
    useMaterial3: true,
  );

  static ThemeData get darkTheme => ThemeData(
    fontFamily: "IBMPlexSansArabic",
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF66AAFF),
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
  );
}


class AppColors{
  static const Color primaryColor = Color(0xFF12D2FF);
  static const Color secondaryDarkColor = Color(0xFF0C9FCC);
  static const Color secondaryLightColor = Color(0xFFA3F4FF);
  static const Color blackColor = Color(0xFF2E2E2E);
  static const Color lightBlackColor = Color(0xFF383838);
  static const Color accentOrangeColor = Color(0xFFFFA454);
  static const Color accentGreenColor = Color(0xFF2FD7A8);
  static const Color accentLightOrangeColor = Color(0xFFFFE082);
}
