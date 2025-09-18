import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline24BoldSourceSansPro => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Source Sans Pro',
        color: appTheme.blue_gray_900,
      );

  TextStyle get headline25BoldSourceSansPro => TextStyle(
        fontSize: 25.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Source Sans Pro',
        color: appTheme.blue_gray_900,
      );

  TextStyle get headline24RegularInter => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Inter',
        color: appTheme.white_A700,
      );

  TextStyle get headline19BoldInter => TextStyle(
        fontSize: 19.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Inter',
        color: appTheme.white_A700,
      );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title20BoldOpenSans => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Open Sans',
        color: appTheme.white_A700,
      );

  TextStyle get title18BoldOpenSans => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Open Sans',
        color: appTheme.white_A700,
      );

  TextStyle get title18SemiBoldPoppins => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Poppins',
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body15SemiBoldOpenSans => TextStyle(
        fontSize: 15.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Open Sans',
        color: appTheme.white_A700,
      );

  TextStyle get body15RegularInter => TextStyle(
        fontSize: 15.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Inter',
        color: appTheme.white_A700,
      );

  TextStyle get body16RegularInter => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Inter',
        color: appTheme.white_A700,
      );

  TextStyle get body13RegularInter => TextStyle(
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Inter',
        color: appTheme.white_A700,
      );

  // Label Styles
  // Small text styles for labels and captions

  TextStyle get label9RegularInter => TextStyle(
        fontSize: 9.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Inter',
      );

  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyTextPoppins => TextStyle(
        fontFamily: 'Poppins',
      );
}
