import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.keyboardType,
    this.maxLine,
    this.maxLength,
    this.validator,
    this.onChanged,
    this.hintStyle,
    this.labelStyle,
    this.abscureText = false,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final bool abscureText;
  final TextInputType? keyboardType;
  final int? maxLine;
  final int? maxLength;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 5),

      child: TextFormField(
        controller: controller,
        validator: validator,
        onChanged: onChanged,
        onTap: onTap,
        obscureText: abscureText,
        maxLines: maxLine ?? 1,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: labelStyle,
          hintStyle: hintStyle,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}
