import 'package:flutter/material.dart';

class CustomDropdownButton<T> extends StatelessWidget {
  const CustomDropdownButton({
    super.key,
    this.value,
    required this.items,
    required this.onchange,
    this.padding,
    required this.isExpanded,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onchange;
  final EdgeInsetsGeometry? padding;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      value: value,
      padding: padding,
      isExpanded: isExpanded,
      items: items,
      onChanged: onchange,
    );
  }
}
