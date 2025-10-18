import 'package:flutter/material.dart';
import 'package:music_player_app_mk/themes/light_mode.dart';
import 'package:music_player_app_mk/themes/dark_mode.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeMode = lightModeTheme;
  ThemeData get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == darkModeTheme;

  set themeMode(ThemeData themeMode) {
    _themeMode = themeMode;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeMode == lightModeTheme) {
      _themeMode = darkModeTheme;
    } else {
      _themeMode = lightModeTheme;
    }
    notifyListeners();
  }
}
