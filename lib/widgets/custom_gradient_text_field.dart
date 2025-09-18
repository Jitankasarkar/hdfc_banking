import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';
import '../core/app_export.dart';

/**
 * CustomGradientTextField - A customizable text form field with gradient background support
 * 
 * This component provides a text input field with gradient background decoration,
 * configurable padding, margin, validation, and keyboard type support.
 * 
 * @param controller - TextEditingController for managing text input
 * @param hintText - Placeholder text shown when field is empty
 * @param gradientColors - List of colors for the gradient background
 * @param gradientAngle - Angle of the gradient in degrees (default: 88.0)
 * @param padding - Internal padding for the text field
 * @param margin - External margin around the text field
 * @param validator - Validation function for form validation
 * @param keyboardType - Type of keyboard to show for input
 * @param onChanged - Callback function when text changes
 * @param enabled - Whether the text field is enabled for input
 * @param maxLines - Maximum number of lines for the text field
 */
class CustomGradientTextField extends StatelessWidget {
  CustomGradientTextField({
    Key? key,
    this.controller,
    this.hintText,
    this.gradientColors,
    this.gradientAngle,
    this.padding,
    this.margin,
    this.validator,
    this.keyboardType,
    this.onChanged,
    this.enabled,
    this.maxLines,
    this.onTap,
  }) : super(key: key);

  /// Controller for managing the text input
  final TextEditingController? controller;

  /// Placeholder text shown when the field is empty
  final String? hintText;

  /// List of colors for the gradient background
  final List<Color>? gradientColors;

  /// Angle of the gradient in degrees
  final double? gradientAngle;

  /// Internal padding for the text field
  final EdgeInsets? padding;

  /// External margin around the text field
  final EdgeInsets? margin;

  /// Validation function for form validation
  final String? Function(String?)? validator;

  /// Type of keyboard to show for input
  final TextInputType? keyboardType;

  /// Callback function when text changes
  final Function(String)? onChanged;

  /// Whether the text field is enabled for input
  final bool? enabled;

  /// Maximum number of lines for the text field
  final int? maxLines;

  /// Callback function when field is tapped
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.only(right: 26.h),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType ?? TextInputType.text,
        onChanged: onChanged,
        enabled: enabled ?? true,
        maxLines: maxLines ?? 1,
        onTap: onTap,
        style: TextStyle(color: Colors.white), // Added white text color
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
              color:
                  Colors.white.withAlpha(179)), // Added white hint text color
          contentPadding: padding ?? EdgeInsets.all(12.h),
          border: GradientOutlineInputBorder(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: gradientColors ??
                  [
                    Color(0xFFD9D9D9),
                    appTheme.gray_600,
                  ],
              transform:
                  GradientRotation(_degreesToRadians(gradientAngle ?? 88.0)),
            ),
            width: 1.h,
          ),
          enabledBorder: GradientOutlineInputBorder(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: gradientColors ??
                  [
                    Color(0xFFD9D9D9),
                    appTheme.gray_600,
                  ],
              transform:
                  GradientRotation(_degreesToRadians(gradientAngle ?? 88.0)),
            ),
            width: 1.h,
          ),
          focusedBorder: GradientOutlineInputBorder(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: gradientColors ??
                  [
                    Color(0xFFD9D9D9),
                    appTheme.gray_600,
                  ],
              transform:
                  GradientRotation(_degreesToRadians(gradientAngle ?? 88.0)),
            ),
            width: 2.h,
          ),
          errorBorder: GradientOutlineInputBorder(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                appTheme.red300,
                appTheme.red700,
              ],
            ),
            width: 1.h,
          ),
          focusedErrorBorder: GradientOutlineInputBorder(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                appTheme.red300,
                appTheme.red700,
              ],
            ),
            width: 2.h,
          ),
        ),
      ),
    );
  }

  /// Helper method to convert degrees to radians
  double _degreesToRadians(double degrees) {
    return degrees * (3.14159265359 / 180.0);
  }
}
