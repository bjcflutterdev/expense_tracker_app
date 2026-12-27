import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.style,
    this.fontsize = 15,
    this.color,
    this.fontWeight = FontWeight.bold,
    this.textAlign = TextAlign.start,
    this.decoration,
  });

  final String text;
  final TextStyle? style;
  final double fontsize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 1),
      child: Text(
        text,
        style: (style ?? const TextStyle()).copyWith(
          fontSize: fontsize,
          color: color,
          fontWeight: fontWeight,
          decoration: decoration,
        ),
        textAlign: textAlign,
      ),
    );
  }
}
