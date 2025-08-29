import 'package:flutter/material.dart';
import 'package:solva/helper/styles.dart';
import '../core/app_storage.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode currentThemeMood = ThemeMode.light;

  ThemeProvider() {
    _loadThemeMode();
  }

  toggleTheme(bool darkThemeSwitchValue) {
    currentThemeMood = darkThemeSwitchValue ? ThemeMode.dark : ThemeMode.light;
    _saveThemeMode();
    notifyListeners();
  }

  Future<void> _saveThemeMode() async {
    await AppStorage.setString('themeMode', currentThemeMood == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> _loadThemeMode() async {
    String? savedTheme = AppStorage.getString('themeMode');
    if (savedTheme == 'dark') {
      currentThemeMood = ThemeMode.dark;
    } else {
      currentThemeMood = ThemeMode.light;
    }
    notifyListeners();
  }

  Color get cardThem => currentThemeMood == ThemeMode.light
      ? Styles.PRIMARY_COLOR :  Styles.WHITE_COLOR;
}