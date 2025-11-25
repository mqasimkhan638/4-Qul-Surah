import 'package:flutter/material.dart';

class ReusableText extends StatelessWidget {
  final String text;
  final Color color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign textAlign;

  const ReusableText({
    super.key,
    required this.text,
    this.color = Colors.white,
    this.fontSize,
    this.fontWeight,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
