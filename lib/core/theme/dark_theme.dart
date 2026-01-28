// theme/dark_theme.dart
import 'package:flutter/material.dart';

class DarkTheme {
  // Color scheme for dark theme
  // Uses darker colors for better readability in low-light conditions
  final ColorScheme _colorScheme = const ColorScheme.dark(
    primary: Color(0xFF250129), // Primary brand color
    onPrimary: Color.fromARGB(255, 240, 222, 241), // Text on primary
    surface: Color(0xFF1E1E2F), // Surface elements
    onSurface: Color.fromARGB(255, 240, 222, 241), // Text on background
    error: Colors.red, // Error color
  );

  // Typography system for dark theme (matching light theme structure)
  TextTheme get _textTheme => TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
    headlineSmall: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
    titleLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: _colorScheme.onPrimary,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: _colorScheme.onPrimary),
    bodyMedium: TextStyle(fontSize: 14, color: _colorScheme.onPrimary),
    bodySmall: TextStyle(fontSize: 12, color: _colorScheme.onPrimary),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: _colorScheme.onPrimary,
    ),
  );

  // Input field styling for dark theme (matching light theme structure)
  InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF2D2D44),
    errorStyle: _textTheme.bodySmall!.copyWith(
      color: Colors.red,
      fontWeight: FontWeight.w600,
    ),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade700),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade700),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: _colorScheme.onPrimary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE63946), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    hintStyle: const TextStyle(color: Colors.grey),
  );

  // Elevated button styling for dark theme (matching light theme structure)
  ElevatedButtonThemeData get _elevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _colorScheme.onPrimary,
      foregroundColor: _colorScheme.primary,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      elevation: 2,
      shadowColor: Colors.black.withAlpha(26),
    ),
  );

  // Text button styling for dark theme (matching light theme structure)
  TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: _colorScheme.onPrimary,
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  // Outlined button styling for dark theme (matching light theme structure)
  OutlinedButtonThemeData get _outlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: _colorScheme.onPrimary,
      side: BorderSide(color: _colorScheme.primary, width: 2),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  // Card styling for dark theme (matching light theme structure)
   CardThemeData get _cardTheme => CardThemeData(
    color: const Color(0xFF1E1E2F),
    elevation: 2,
    shadowColor: Colors.black.withAlpha(13),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    margin: const EdgeInsets.all(12),
  );

  // AppBar styling for dark theme
  AppBarTheme get _appBarTheme => AppBarTheme(
    backgroundColor: Color(0xFF0D030D),
    foregroundColor: _colorScheme.onPrimary,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: _colorScheme.onPrimary,
    ),
  );

  // Bottom navigation styling for dark theme
  BottomNavigationBarThemeData get _bottomNavigationBarTheme =>
      BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF1E1E2F),
        selectedItemColor: _colorScheme.primary,
        unselectedItemColor: Colors.grey,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
      );
  // List tile styling for dark theme
  ListTileThemeData get _listTileTheme => ListTileThemeData(
    iconColor: _colorScheme.onPrimary,
    textColor: _colorScheme.onPrimary,
  );
  ToggleButtonsThemeData get _toggleButtonsThemeData => ToggleButtonsThemeData(
    selectedColor: _colorScheme.primary,
    color: Color.fromARGB(
      255,
      240,
      222,
      241,
    ), // Text/icon color when not selected
    borderRadius: BorderRadius.circular(25),
    fillColor: _colorScheme.onPrimary,
    borderWidth: 1.5,
    borderColor: _colorScheme.onPrimary, // High-contrast border
    selectedBorderColor: Color.fromARGB(255, 146, 69, 154),
    textStyle: _textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w600),
  );

  IconThemeData get _iconThemeData =>
      IconThemeData(color: _colorScheme.onPrimary, size: 25);
  IconButtonThemeData get _iconButtonThemeData => IconButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(_colorScheme.onPrimary),
      backgroundColor: WidgetStateProperty.all<Color>(_colorScheme.primary),
      fixedSize: WidgetStateProperty.all<Size>(Size(40, 40)),
      iconSize: WidgetStateProperty.all<double>(20),
      iconColor: WidgetStateProperty.all<Color>(_colorScheme.onPrimary),
    ),
  );
  // Main theme data object for dark theme
  ThemeData get themeData => ThemeData(
    useMaterial3: true, // Enable Material Design 3
    brightness: Brightness.dark, // Dark theme brightness
    colorScheme: _colorScheme, // Color system
    textTheme: _textTheme, // Typography
    inputDecorationTheme: _inputDecorationTheme, // Input fields
    elevatedButtonTheme: _elevatedButtonTheme, // Primary buttons
    textButtonTheme: _textButtonTheme, // Text buttons
    outlinedButtonTheme: _outlinedButtonTheme, // Outline buttons
    cardTheme: _cardTheme, // Cards
    appBarTheme: _appBarTheme, // App bar
    bottomNavigationBarTheme: _bottomNavigationBarTheme, // Bottom nav
    listTileTheme: _listTileTheme, // List tiles
    scaffoldBackgroundColor: const Color(0xFF0D030D), // Background
    fontFamily: 'Roboto', // Default font family
    iconTheme: _iconThemeData,
    toggleButtonsTheme: _toggleButtonsThemeData,
    iconButtonTheme: _iconButtonThemeData,
  );
}
