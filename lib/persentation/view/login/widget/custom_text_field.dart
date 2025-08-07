import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final bool isPassword;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final String? errorText;

  const CustomTextField({
    super.key,
    this.isPassword = false,
    this.validator,
    this.textInputType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    OutlineInputBorder borderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.grey),
    );

    OutlineInputBorder focusedBorderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.blue, width: 2),
    );

    return isPassword
        ?Obx(()=> Center(
            child: SizedBox(
              height: 80.h,
              // 60.h,
              child: TextFormField(
                onChanged: onChanged,
                controller: controller.passwordController,
                obscureText: controller.isPasswordHidden.value,
                decoration: InputDecoration(
                  errorText: errorText,
                  contentPadding: EdgeInsets.only(left: 10.w),
                  border: borderStyle,
                  enabledBorder: borderStyle,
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
            height:80.h,
            //  60.h,
            child: TextFormField(
              onChanged: onChanged,
              keyboardType: textInputType,
              textInputAction: textInputAction,
              // validator: validator,
              controller: controller.emailController,
              decoration: InputDecoration(
                errorText: errorText,
                contentPadding: EdgeInsets.only(left: 10.w),
                border: borderStyle,
                enabledBorder: borderStyle,
                focusedBorder: focusedBorderStyle,
              ),
              cursorColor: Colors.blue,
            ),
          ));
  }
}
