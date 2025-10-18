import 'package:flutter/material.dart';

ThemeData darkModeTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color.fromARGB(255, 20, 162, 25),

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey.shade900,
    foregroundColor: Colors.grey.shade100,
  ),

  colorScheme: ColorScheme.dark(
    surface: Colors.grey.shade900,
    inverseSurface: Colors.grey.shade300,
    primary: Colors.grey.shade500,
    secondary: Colors.grey.shade800,
    inversePrimary: Colors.grey.shade100,
  ),
);
