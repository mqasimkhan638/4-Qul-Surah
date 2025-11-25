import 'package:flutter/material.dart';

class ReusableTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final BorderRadiusGeometry borderRadius;

  const ReusableTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.textColor = Colors.black,
    this.fontSize,
    this.fontWeight,
    this.width,
    this.height,
    this.backgroundColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(30.0)),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: fontWeight ?? FontWeight.w600,
            fontFamily: "inter",
          ),
        ),
      ),
    );
  }
}
