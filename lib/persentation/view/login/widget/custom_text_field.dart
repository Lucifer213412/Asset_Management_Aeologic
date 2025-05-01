import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
 // final String label;
  final bool isPassword;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
//    required this.label,
    this.isPassword = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();

    return isPassword
        ? Obx(() => TextFormField(
      controller: controller.passwordController,
      obscureText: controller.isPasswordHidden.value,
      validator: validator,
      decoration: InputDecoration(
      //  labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(controller.isPasswordHidden.value
              ? Icons.visibility_off
              : Icons.visibility),
          onPressed: controller.togglePasswordVisibility,
        ),
      ),
    ))
        : TextFormField(
      controller: controller.emailController,
      validator: validator,
      decoration: const InputDecoration(
     //   labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }
}
