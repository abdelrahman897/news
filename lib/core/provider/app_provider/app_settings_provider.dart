import 'package:flutter/material.dart';
import 'package:news/core/provider/app_provider/app_shared_prefrance_provider.dart';

class AppSettingsProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentThemeMode = ThemeMode.light;

  Future<void> loadSettings() async {
    currentLanguage =  AppSharedPrefranceProvider.getLanguage();
    bool isDark =  AppSharedPrefranceProvider.getTheme();
    currentThemeMode =  isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void changeCurrentLanguage(String newLanguage) {
    if(newLanguage == currentLanguage) return;
    currentLanguage = newLanguage;
    AppSharedPrefranceProvider.setLanguage(newLanguage);
    notifyListeners();
  }

  void changeCurrentThemeMode(ThemeMode newThemeMode) {
    if(newThemeMode == currentThemeMode) return;
    currentThemeMode = newThemeMode;
    AppSharedPrefranceProvider.setTheme(newThemeMode == ThemeMode.dark);
    notifyListeners();
  }
}
