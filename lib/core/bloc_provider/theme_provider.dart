import 'package:flutter/material.dart';
import '../local/preferences/secure_prefs.dart';
import '../utils/app_colors.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = SecurePreferences.instance.isDarkMode
      ? darkMode
      : lightMode;

  ThemeData get themeData => _themeData;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }

  bool get isDarkMode => _themeData == darkMode;
}
