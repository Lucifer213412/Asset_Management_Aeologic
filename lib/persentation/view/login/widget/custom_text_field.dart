// import 'package:assest_managment/core/constants/app_text_styles.dart';
// import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CustomTextField extends StatelessWidget {
//  // final String label;
//   final bool isPassword;
//   final String? Function(String?)? validator;
//   final TextInputType textInputType;
//   final TextInputAction textInputAction;
//
//   const CustomTextField({
//     super.key,
// //    required this.label,
//     this.isPassword = false,
//     this.validator,
//     this.textInputType = TextInputType.text,
//     this.textInputAction = TextInputAction.done,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<AuthController>();
//
//     return isPassword
//         ? Obx(() => Center(
//           child: SizedBox(
//                 height: 60.h,
//             child: TextFormField(
//                   controller: controller.passwordController,
//                   obscureText: controller.isPasswordHidden.value,
//                   validator: validator,
//                   decoration: InputDecoration(
//                   //  labelText: label,
//                     contentPadding: EdgeInsets.only(left: 10.w),
//             border: const OutlineInputBorder(),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: const BorderSide(color: Colors.blue, width: 2),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//             suffixIcon: IconButton(
//               icon: Icon(controller.isPasswordHidden.value
//                   ? Icons.visibility_off
//                   : Icons.visibility),
//               onPressed: controller.togglePasswordVisibility,
//             ),
//                   ),
//               cursorColor: Colors.blue,
//                 ),
//           ),
//         ))
//         : Center(
//           child: SizedBox(
//             height: 60.h,
//             child: TextFormField(
//                   keyboardType: textInputType,
//                   textInputAction: textInputAction,
//                   controller: controller.emailController,
//                   validator: validator,
//                   decoration:  InputDecoration(
//                  //   labelText: label,
//                     contentPadding: EdgeInsets.only(left: 10.w),
//             border: OutlineInputBorder(),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: const BorderSide(color: Colors.blue, width: 2),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 cursorColor: Colors.blue,
//                 ),
//           ),
//         );
//   }
// }

import 'package:assest_managment/core/constants/app_text_styles.dart';
import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextInputType textInputType;
  final TextInputAction textInputAction;

  const CustomTextField({
    super.key,
    this.isPassword = false,
    this.validator,
    this.textInputType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    OutlineInputBorder borderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8), // 👈 Uniform border radius
      borderSide: const BorderSide(color: Colors.grey),
    );

    OutlineInputBorder focusedBorderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.blue, width: 2),
    );

    return isPassword
        ? Obx(() => Center(
      child: SizedBox(
        height: 60.h,
        child: TextFormField(
          controller: controller.passwordController,
          obscureText: controller.isPasswordHidden.value,
          validator: validator,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 10.w),
            border: borderStyle,
            enabledBorder: borderStyle, // 👈 Add this
            focusedBorder: focusedBorderStyle,
            suffixIcon: IconButton(
              icon: Icon(controller.isPasswordHidden.value
                  ? Icons.visibility_off
                  : Icons.visibility),
              onPressed: controller.togglePasswordVisibility,
            ),
          ),
          cursorColor: Colors.blue,
        ),
      ),
    ))
        : Center(
      child: SizedBox(
        height: 60.h,
        child: TextFormField(
          keyboardType: textInputType,
          textInputAction: textInputAction,
          controller: controller.emailController,
          validator: validator,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 10.w),
            border: borderStyle,
            enabledBorder: borderStyle, // 👈 Add this
            focusedBorder: focusedBorderStyle,
          ),
          cursorColor: Colors.blue,
        ),
      ),
    );
  }
}

