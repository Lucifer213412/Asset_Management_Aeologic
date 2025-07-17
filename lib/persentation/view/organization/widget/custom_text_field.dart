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

  const CustomTextField({
    super.key,
    required this.controller,
     this.label,
    this.maxLength = 20,
    this.maxLines =1,
    this.validator,
    this.errorText,
    this.onChanged,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      maxLength: maxLength,
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: label,
        errorText: errorText,
        counterText: '',
        //labelText: label,
        //floatingLabelBehavior: FloatingLabelBehavior.always,
        alignLabelWithHint: true,
        border:
        OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
        filled: true,
        fillColor: Colors.blue.shade50,
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      cursorColor: Colors.blue,
    );
  }
}
