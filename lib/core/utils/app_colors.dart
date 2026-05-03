import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const appColor = Color(0xFFEA4057);
  static const primaryBtnTextColor = Color(0xFFFFFFFF);
  static const successColor = Color(0xFF00C853);
  static const errorColor = Color(0xFFEA5455);
}

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: const Color(0xFFFFFFFF), //screen bg
    secondaryContainer: const Color(0xFFFCECED), // secondary btn
    primaryContainer: const Color(0xFFF5F5F5), //screen fg
    primary: const Color(0xFF1B1B1B), // text primary
    secondary: const Color(0xFF555555), // text secondary
    tertiary: Colors.grey.shade500, //text-field icons
    outline: const Color(0xFFE5E5EA), //dividers-borders
    shadow: const Color(0xFFE0E0E0), // bg shadow
    scrim: const Color(0xFFFEFFFC), // light-mode white
    surfaceTint: const Color(0xFFAAAFB9), // inactive nav items
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: const Color(0xFF0A0D15), // screen bg
    secondaryContainer: const Color(0xFF242529), // secondary btn
    primaryContainer: const Color(0xFF1C1C1E),
    primary: const Color(0xFFFFFFFF), // text primary
    secondary: const Color(0xFF92959B), // text secondary
    tertiary: Colors.black,
    outline: const Color(0xFF555555),
    shadow: const Color(0xFF30323A),
    surfaceTint: const Color(0xFF3C4350),
  ),
);
