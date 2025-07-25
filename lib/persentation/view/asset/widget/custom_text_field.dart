import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final int? maxLength;
  final int? maxLines;
  final String? Function(String?)? validator;
  final String? errorText;
  final void Function(String)? onChanged;
  final String? hintText;

  const CustomTextField({
    super.key,
    required this.controller,
     this.label,
    this.maxLength = 20,
    this.maxLines = 1,
    this.validator,
    this.errorText,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLength: maxLength,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        counterText: '',
        labelText: label,
        hintText: hintText,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold),
        errorText: errorText?.isEmpty ?? true ? null : errorText,
        //alignLabelWithHint: true,
        filled: true,
        fillColor: Colors.blue.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.px8.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
      ),
      cursorColor: Colors.blue,
    );
  }
}
