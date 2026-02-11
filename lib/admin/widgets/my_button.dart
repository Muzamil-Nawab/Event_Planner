import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry margin;
  final BorderSide? borderSide;
  // final Icon? icon;
  final bool isOutlined; // Key property for the two styles

  const MyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.height = 55,
    this.borderRadius = 10,
    this.margin = const EdgeInsets.all(0),
    this.borderSide,
    // this.icon,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colors based on button style
    final Color primaryColor = Color(0xFF274D76); // Blue from your code
    final Color outlineColor = Color(0xFF274D76); // Assuming Blue for border

    // For outlined button: transparent background, blue text, orange border
    // For filled button: blue background, white text, no border

    final Color bgColor = isOutlined
        ? Colors.transparent
        : (backgroundColor ?? primaryColor);

    final Color txtColor = isOutlined
        ? (textColor ?? primaryColor)
        : (textColor ?? Colors.white);

    final Color borderColor = isOutlined
        ? (borderSide?.color ?? outlineColor)
        : Colors.transparent;

    final double borderWidth = isOutlined ? (borderSide?.width ?? 1.5) : 0;

    return Container(
      width: double.infinity,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        // Add gradient only for filled button if you want
        gradient: !isOutlined && backgroundColor == null
            ? LinearGradient(
                colors: [primaryColor, primaryColor.withOpacity(0.9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: isOutlined
              ? primaryColor.withOpacity(0.1)
              : Colors.white.withOpacity(0.2),
          highlightColor: isOutlined
              ? primaryColor.withOpacity(0.05)
              : Colors.white.withOpacity(0.1),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // if (icon != null) ...[
                //   Icon(icon!.icon, color: txtColor, size: icon!.size),
                //   const SizedBox(width: 6),
                // ],
                Text(
                  text,
                  style: TextStyle(
                    color: txtColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
