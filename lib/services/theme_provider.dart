import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  Color _themeColor = Colors.indigo;
  static const _themeColorKey = 'theme_color';

  ThemeProvider() {
    _loadThemeColor();
  }

  Color get themeColor => _themeColor;

  set themeColor(Color newColor) {
    if (_themeColor != newColor) {
      _themeColor = newColor;
      _saveThemeColor(newColor);
      notifyListeners();
    }
  }

  Future<void> _loadThemeColor() async {
    final prefs = await SharedPreferences.getInstance();
    final hexColor = prefs.getString(_themeColorKey);
    if (hexColor != null) {
      _themeColor = Color(int.parse(hexColor));
      notifyListeners();
    }
  }

  Future<void> _saveThemeColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeColorKey, color.value.toRadixString(16));
  }
}