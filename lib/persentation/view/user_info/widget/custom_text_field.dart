import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInputField extends StatefulWidget {
  final TextEditingController controller;
  final String? label;
  final TextInputType inputType;
  final String? Function(String?)? validator;
  final bool isObscure;
  final Widget? suffixIcon;
  final int? maxLength;
  final String? errorText;
  final void Function(String)? onChanged;
  final String? hintText;
  final bool? enabled;

  const CustomInputField({
    super.key,
    required this.controller,
     this.label,
    required this.inputType,
    this.validator,
    this.isObscure = false,
    this.suffixIcon,
    this.maxLength,
    this.errorText,
    this.onChanged,
    this.hintText,
    this.enabled = true,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && widget.onChanged != null) {
        widget.onChanged!(widget.controller.text);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: const TextStyle(
        fontWeight: FontWeight.bold, // 🔹 Make text bold
      ),
      controller: widget.controller,
      keyboardType: widget.inputType,
      obscureText: widget.isObscure,
      maxLength: widget.maxLength,
      focusNode: _focusNode,
      enabled: widget.enabled,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.blue.shade50,
        labelText: widget.label,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 1.5),
          borderRadius: BorderRadius.circular(4),
        ),
        disabledBorder: OutlineInputBorder( // 🔹 This ensures same styling when disabled
          borderSide: const BorderSide(color: Colors.blue, width: 1.5),
          borderRadius: BorderRadius.circular(4),
        ),
        suffixIcon: widget.suffixIcon,
        errorText: widget.errorText,
        counterText: '',
        hintText: widget.hintText,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
      ),
      validator: widget.validator,
      cursorColor: Colors.blue,
    );
  }
}

