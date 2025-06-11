import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType inputType;
  final String? Function(String?)? validator;
  final bool isObscure;
  final Widget? suffixIcon;
  final int? maxLength;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.inputType,
    required this.validator,
    this.isObscure = false,
    this.suffixIcon,
    this.maxLength = 20,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      obscureText: isObscure,
      validator: validator,
      maxLength: maxLength,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
