import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomPrimaryButton - A reusable button component with customizable styling
 * 
 * @param text - The text to display on the button
 * @param onPressed - Callback function when button is pressed
 * @param backgroundColor - Background color of the button
 * @param textColor - Text color of the button
 * @param width - Width of the button
 * @param height - Height of the button
 * @param borderRadius - Border radius of the button
 * @param fontSize - Font size of the button text
 * @param fontWeight - Font weight of the button text
 * @param isEnabled - Whether the button is enabled or disabled
 */
class CustomPrimaryButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool? isEnabled;

  const CustomPrimaryButton({
    Key? key,
    this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.isEnabled,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 56.h,
      child: ElevatedButton(
        onPressed: (isEnabled ?? true) ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Color(0xFF0066FF),
          disabledBackgroundColor:
              (backgroundColor ?? Color(0xFF0066FF)).withAlpha(128),
          elevation: 0,
          shadowColor: appTheme.transparentCustom,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 16.h),
          ),
          padding: EdgeInsets.symmetric(
            vertical: 16.h,
            horizontal: 30.h,
          ),
        ),
        child: Text(
          text ?? "Next",
          style: TextStyleHelper.instance.bodyTextPoppins
              .copyWith(color: textColor ?? appTheme.whiteCustom, height: 1.5),
        ),
      ),
    );
  }
}
