import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider(SharedPreferences prefs)
      : _prefs = prefs,
        _isDark = prefs.getBool(_key) ?? true;

  static const String _key = 'isDarkMode';
  final SharedPreferences _prefs;
  bool _isDark;

  bool get isDark => _isDark;

  void setDark(bool value) {
    _isDark = value;
    _prefs.setBool(_key, value);
    notifyListeners();
  }
}