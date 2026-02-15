import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.black12, // Your brand's primary color
      brightness: Brightness.light, // Explicitly setting brightness to light
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.white, // Custom AppBar color
      foregroundColor: Colors.black,
      elevation: 1,
    ),
    // Define text themes, button styles, etc.
    textTheme: const TextTheme(
      // ... custom text styles
    ),
  );


  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.white, // Your brand's primary color
      brightness: Brightness.dark, // Explicitly setting brightness to light
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      backgroundColor: Colors.black, // Custom AppBar color
      foregroundColor: Colors.white,
      elevation: 1,
    ),
    // Define text themes, button styles, etc.
    textTheme: const TextTheme(
      // ... custom text styles
    ),
  );
}