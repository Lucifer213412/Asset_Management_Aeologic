import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/keyboard_dismis.dart';
import 'package:assest_managment/persentation/view/login/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';



class LoginPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final controller = Get.put(LoginController());

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KeyboardDismissOnTap(
      child: Scaffold(
        appBar: AppBar(title: const Text(AppString.login)),
        body: Padding(
          padding: EdgeInsets.all(Dimensions.px20.r),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // No need for Obx here since it doesn't use any observable
                CustomTextField(
                  label: AppString.email,
                  validator: (value) {
                    if (value == null || value.isEmpty) return AppString.enterEmail;
                    if (!GetUtils.isEmail(value)) return AppString.enterValidEmail;
                    return null;
                  },
                ),
                SizedBox(height: Dimensions.px20.h),

                // Wrap only the password field in Obx
                CustomTextField(
                  label: AppString.password,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return AppString.enterPassword;
                    if (value.length < 6) return AppString.enterValidPassword;
                    return null;
                  },
                ),
                 SizedBox(height: Dimensions.px30.h),

                // Loading state in button wrapped with Obx
                Obx(() => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                  onPressed: () {
                    Helper.dismissKeyboard(context);
                    if (_formKey.currentState!.validate()) {
                      controller.login();
                    }
                  },
                      child: const Text(AppString.login),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

