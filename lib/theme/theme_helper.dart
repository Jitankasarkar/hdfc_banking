import 'package:flutter/material.dart';

String _appTheme = "lightCode";
LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Changes the app theme to [_newTheme].
  void changeTheme(String _newTheme) {
    _appTheme = _newTheme;
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  // App Colors
  Color get white_A700 => Color(0xFFFFFFFF);
  Color get blue_gray_900 => Color(0xFF1A184D);
  Color get blue_gray_100 => Color(0xFFD9D9D9);
  Color get gray_600 => Color(0xFF737373);
  Color get blue_A700 => Color(0xFF0066FF);
  Color get gray_900 => Color(0xFF161622);
  Color get blue_gray_300 => Color(0xFFB4C4F3);
  Color get gray_800 => Color(0xFF25253D);
  Color get gray_700 => Color(0xFF2A2C3C);
  Color get gray_400 => Color(0xFFA2A2A7);

  // Additional Colors
  Color get transparentCustom => Colors.transparent;
  Color get whiteCustom => Colors.white;
  Color get redCustom => Colors.red;
  Color get greyCustom => Colors.grey;

  // Color Shades - Each shade has its own dedicated constant
  Color get red300 => Colors.red.shade300;
  Color get red700 => Colors.red.shade700;
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;

  // Missing color getters for compatibility
  Color get gray900 => gray_900;
  Color get whiteA700 => white_A700;
  Color get blueA700 => blue_A700;
}
