import 'package:quickmind_app/core/theme/dark_theme.dart';
import 'package:quickmind_app/core/theme/light_theme.dart';

class AppThemes {
  // Singleton pattern - provides a single point of access to themes
  static final lightTheme = LightTheme().themeData;
  static final darkTheme = DarkTheme().themeData;
}
