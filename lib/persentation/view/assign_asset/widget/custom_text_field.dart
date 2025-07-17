import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAssignAssetTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final int? maxLength;
  final int? maxLines;
  final String? Function(String?)? validator;
  final String? errorText;
  final void Function(String)? onChanged;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomAssignAssetTextField({
    super.key,
    required this.controller,
    this.label,
    this.maxLength = 20,
    this.maxLines = 1,
    this.validator,
    this.errorText,
    this.onChanged,
    this.readOnly = false,
    this.onTap, required String hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      maxLength: maxLength,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        counterText: '',
        labelText: label,
        errorText: errorText?.isEmpty ?? true ? null : errorText,
        alignLabelWithHint: true,
        filled: true,
        fillColor: Colors.blue.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.px8.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.px8.r),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
      ),
      cursorColor: Colors.blue,
    );
  }
}
