import 'package:flutter/material.dart';

class PlusMinusButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Icon? icon;
  final Color? backgroundColor;

  const PlusMinusButton({
    super.key,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(50), // Makes ripple effect circular
      child: Container(
        width: 40, // Same width and height for perfect circle
        height: 40,
        decoration: BoxDecoration(
          color: backgroundColor ?? Color(0xFF274D76),
          shape: BoxShape.circle, // ✅ This makes it a perfect circle
        ),
        child: icon ?? Icon(Icons.add, color: Colors.white, size: 20),
      ),
    );
  }
}
