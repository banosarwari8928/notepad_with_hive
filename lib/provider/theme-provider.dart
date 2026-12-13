import 'package:flutter/material.dart';
import 'package:hive/themes/dark_mode.dart';
import 'package:hive/themes/lightMode.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightMode;
  ThemeData get themeData => _themeData;

  // is Dark
  bool get isDark => _themeData == darkMode;
  // setter
  set themesetter(themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void ToggleTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
      notifyListeners();
    } else {
      _themeData = lightMode;
      notifyListeners();
    }
  }
}
