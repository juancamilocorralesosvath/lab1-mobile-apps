import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isPassword;
  final String? hintText;

  const CustomInput({
    super.key,
    required this.label,
    this.icon,
    this.isPassword = false,
    this.hintText
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // alinear a la izquierda
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        TextField(
          obscureText: isPassword,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: icon != null ? Icon(
              icon,
              color: Colors.black,
              size: 24,
            ) : null,
            // línea de abajo 
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black26, width: 1.5),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 2.0),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
        ),
      ],
    );
  }
}