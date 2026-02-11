import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final IconData? icon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final bool readOnly;

  const MyTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.keyboardType,
    this.icon,
    this.suffixIcon,
    this.controller,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: TextStyle(color: Colors.black),
      controller: controller,
      obscureText: obscureText, // ✅ USED
      keyboardType: keyboardType, // ✅ USED
      textInputAction: TextInputAction.next, // ✅ smoother typing
      decoration: InputDecoration(
        disabledBorder: InputBorder.none,
        fillColor: Color(0xFFE8EEF3),

        filled: true,
        hintText: hintText,

        hintStyle: TextStyle(color: Colors.black54),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 20,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}



