import 'package:flutter/material.dart';

class CustomToggleButtons extends StatelessWidget {
  final List<String> labels;
  final List<bool> isSelected;
  final void Function(int index)? onPressed;

  const CustomToggleButtons({
    super.key,
    required this.labels,
    required this.isSelected,
    this.onPressed,
  });

  static const Color primaryColor = Color(0xFF4361EE);
  static const Color lightFill = Color.fromARGB(255, 206, 218, 245);

  @override
  Widget build(BuildContext context) {
    return ToggleButtons(
      isSelected: isSelected,
      onPressed: onPressed,
      children: labels.map((label) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(label,),
        );
      }).toList(),
    );
  }
}
