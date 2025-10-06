import 'package:flutter/material.dart';
import 'package:frontend/themes/dark_theme.dart';
import 'package:frontend/themes/light_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Themeprovider with ChangeNotifier {
  late ThemeData _themeData;
  late SharedPreferences _prefs;
  bool _isInitialized = false;

  ThemeData get themeData => _themeData;
  bool get isdarkmode => _themeData == darkmode;
  bool get isInitialized => _isInitialized;

  Themeprovider() {
    _init();
  }

  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
    bool isDark = _prefs.getBool('isDarkMode') ?? false;
    _themeData = isDark ? darkmode : lightMode;
    _isInitialized = true;
    notifyListeners();
  }

  set themeDate(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleMethod() {
    _themeData = (_themeData == darkmode) ? lightMode : darkmode;
    _prefs.setBool('isDarkMode', _themeData == darkmode);
    notifyListeners();
  }
}
