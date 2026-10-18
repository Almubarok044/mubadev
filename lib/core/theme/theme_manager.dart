import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeManager {
  static const String _themeKey = 'user_theme_mode';
  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier(ThemeMode.light);

  /// Initializes the theme from persistent storage.
  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);
      if (savedTheme == 'dark') {
        themeNotifier.value = ThemeMode.dark;
      } else if (savedTheme == 'light') {
        themeNotifier.value = ThemeMode.light;
      }
    } catch (e) {
      debugPrint('ThemeManager init error: $e');
    }
  }

  /// Toggles theme between light and dark, and persists the choice.
  static Future<void> toggleTheme() async {
    final nextTheme = themeNotifier.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    themeNotifier.value = nextTheme;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _themeKey,
        nextTheme == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (e) {
      debugPrint('ThemeManager toggleTheme persist error: $e');
    }
  }
}
