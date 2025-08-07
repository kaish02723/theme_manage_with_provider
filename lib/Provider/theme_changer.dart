import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ThemeChangerProvider with ChangeNotifier {


  // ThemeMode _currentTheme = ThemeMode.light;
  //
  // ThemeMode get currentTheme => _currentTheme;
  // checkTheme() {
  //   bool isDarkMode = _currentTheme == ThemeMode.dark;
  //   _currentTheme = isDarkMode ? ThemeMode.light : ThemeMode.dark;
  //   notifyListeners();
  // }

  ThemeMode theme = ThemeMode.light;
  toggleTheme() {
  if (theme == ThemeMode.dark) {
  theme = ThemeMode.light;
  } else {
  theme = ThemeMode.dark;
  }
  notifyListeners();
  }

  var lightTheme=ThemeData(
    brightness: Brightness.light
  );
  var darkTheme=ThemeData(
    brightness: Brightness.dark
  );
}
