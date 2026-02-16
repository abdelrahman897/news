import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPrefranceProvider extends ChangeNotifier {
  static late SharedPreferences _prefs;
  static const String _themeKey = 'isDarkMode';
  static const String _languageKey = 'language';

  static Future<void> initSharedPreferences() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setTheme(bool isDark) async =>
      await _prefs.setBool(_themeKey, isDark);

  static bool getTheme() => _prefs.getBool(_themeKey) ?? false;

  static Future<void> setLanguage(String language) async =>
      await _prefs.setString(_languageKey, language);

  static String getLanguage() => _prefs.getString(_languageKey) ?? "en";
}
