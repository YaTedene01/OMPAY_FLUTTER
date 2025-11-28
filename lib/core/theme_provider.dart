import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeData get themeData {
    return ThemeData(
      brightness: _isDarkMode ? Brightness.dark : Brightness.light,
      primaryColor: _isDarkMode ? Colors.grey[900] : Colors.white,
      scaffoldBackgroundColor: _isDarkMode ? const Color(0xFF1c1b21) : Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.white,
        foregroundColor: _isDarkMode ? Colors.white : Colors.black,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.white,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: _isDarkMode ? Colors.white : Colors.black),
        bodyMedium: TextStyle(color: _isDarkMode ? Colors.white : Colors.black),
      ),
      // Add more theme customizations as needed
    );
  }
}