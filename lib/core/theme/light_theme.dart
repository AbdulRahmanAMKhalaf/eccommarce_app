import 'package:flutter/material.dart';

class LightTheme {
  // 1. Color scheme for light theme
  final ColorScheme _colorScheme = const ColorScheme.light(
    primary: Color(0xFF250129), // Primary brand color
    onPrimary: Color.fromARGB(
      255,
      240,
      222,
      241,
    ), // Text/icons on primary color
    surface: Colors.white,
    onSurface: Colors.black87,
    error: Color(0xFFE63946),
  );

  // 2. Typography system for light theme
  TextTheme get _textTheme => const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    headlineSmall: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    titleLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Colors.black87,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
    bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    bodySmall: TextStyle(fontSize: 12, color: Colors.black54),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Colors.black87,
    ),
  );

  // 3. Input field styling
  InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    errorStyle: _textTheme.bodySmall!.copyWith(
      color: Colors.red,
      fontWeight: FontWeight.w600,
    ),

    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: _colorScheme.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE63946), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    hintStyle: _textTheme.bodySmall!.copyWith(
      color: Colors.grey,
      fontWeight: FontWeight.w600,
    ),
  );

  // 4. Elevated button styling (uses colorScheme.onPrimary for text/icon color)
  ElevatedButtonThemeData get _elevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _colorScheme.primary,
      foregroundColor: _colorScheme.onPrimary, // changed: uses onPrimary
      padding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      elevation: 2,
      shadowColor: Colors.black.withAlpha(26),
    ),
  );

  // 5. Text button styling (if button shows atop primary, use onPrimary)
  TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: _colorScheme
          .primary, // if background is primary, could combine primary/onPrimary as needed
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  // 6. Outlined button styling
  OutlinedButtonThemeData get _outlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: _colorScheme.primary,
      side: BorderSide(color: _colorScheme.primary, width: 2),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  // 7. Card styling
  CardThemeData get _cardTheme => CardThemeData(
    color: Colors.white,
    elevation: 2,
    shadowColor: Colors.black.withAlpha(13),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    margin: const EdgeInsets.all(12),
  );

  // 8. AppBar styling: if AppBar background is _colorScheme.primary, then use onPrimary for title/foreground
  late final AppBarTheme _appBarTheme = AppBarTheme(
    backgroundColor: const Color.fromARGB(
      255,
      240,
      222,
      241,
    ), // change this to _colorScheme.primary if you want a primary AppBar
    foregroundColor:
        _colorScheme.primary, // icons/buttons use colorScheme.primary
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: _colorScheme
          .primary, // If AppBar's background is primary, use onPrimary here instead
    ),
    // If backgroundColor: _colorScheme.primary, then: color: _colorScheme.onPrimary
  );

  // 9. Bottom navigation styling
  BottomNavigationBarThemeData get _bottomNavigationBarTheme =>
      BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: _colorScheme.primary, // can use _colorScheme.primary
        unselectedItemColor: Colors.grey,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
      );

  // 10. List tile styling
  late final ListTileThemeData _listTileTheme = ListTileThemeData(
    iconColor: _colorScheme.primary, // uses primary
    textColor: Colors.black87,
  );

  // 11. Toggle buttons styling (uses onPrimary on primary background)
  ToggleButtonsThemeData get _toggleButtonsThemeData => ToggleButtonsThemeData(
    selectedColor: _colorScheme.primary, // Text/icon color when selected
    color: Colors.black, // Text/icon color when not selected
    borderRadius: BorderRadius.circular(25),
    borderWidth: 1.5,
    borderColor: Colors.black87, // High-contrast border
    selectedBorderColor: Colors.black,
    textStyle: _textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w600),
  );

  IconThemeData get _iconThemeData =>
      IconThemeData(color: _colorScheme.primary, size: 25);
  IconButtonThemeData get _iconButtonThemeData => IconButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(_colorScheme.primary),
      backgroundColor: WidgetStateProperty.all<Color>(_colorScheme.onPrimary),
      fixedSize: WidgetStateProperty.all<Size>(Size(40, 40)),
      iconSize: WidgetStateProperty.all<double>(20),
      iconColor: WidgetStateProperty.all<Color>(_colorScheme.primary),
      
    ),
  );

  // 12. Main theme data object
  ThemeData get themeData => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: _colorScheme,
    textTheme: _textTheme,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
    textButtonTheme: _textButtonTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
    cardTheme: _cardTheme,
    appBarTheme: _appBarTheme,
    bottomNavigationBarTheme: _bottomNavigationBarTheme,
    listTileTheme: _listTileTheme,
    scaffoldBackgroundColor: const Color.fromARGB(255, 240, 222, 241),
    fontFamily: 'Roboto',
    toggleButtonsTheme: _toggleButtonsThemeData,
    iconTheme: _iconThemeData,
    iconButtonTheme: _iconButtonThemeData,
  );
}
