import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomInputField extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final TextInputType inputType;
//   final String? Function(String?)? validator;
//   final bool isObscure;
//   final Widget? suffixIcon;
//   final int? maxLength;
//   final String? errorText;
//   final void Function(String)? onChanged;
//
//   const CustomInputField({
//     super.key,
//     required this.controller,
//     required this.label,
//     required this.inputType,
//     required this.validator,
//     this.isObscure = false,
//     this.suffixIcon,
//     this.maxLength = 30,
//     this.errorText,
//     this.onChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: inputType,
//       obscureText: isObscure,
//       validator: validator,
//       maxLength: maxLength,
//       onChanged: onChanged,
//       decoration: InputDecoration(
//         counterText: '',
//         labelText: label,
//         border:
//         OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.px8.r)),
//         filled: true,
//         fillColor: Colors.blue.shade50,
//         errorText: errorText,
//       ),
//       // decoration: InputDecoration(
//       //   counterText: '',
//       //   labelText: label,
//       //   border: const OutlineInputBorder(),
//       //   suffixIcon: suffixIcon,
//       //
//       // ),
//     );
//   }
// }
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
      controller: widget.controller,
      keyboardType: widget.inputType,
      obscureText: widget.isObscure,
      maxLength: widget.maxLength,
      focusNode: _focusNode,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.blue.shade50,
        labelText: widget.label,
        border: const OutlineInputBorder(),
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
    );
  }
}

