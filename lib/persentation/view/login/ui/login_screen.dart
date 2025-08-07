import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/icon_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/keyboard_dismis.dart';
import 'package:assest_managment/persentation/view/login/widget/custom_text_field.dart';
import 'package:assest_managment/persentation/view/widget/buttons/custom_button.dart';
import 'package:assest_managment/persentation/view_model/login_contoller/login_contoller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final controller = Get.put(AuthController());

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KeyboardDismissOnTap(
      child: Scaffold(
        //    appBar: AppBar(),
        bottomNavigationBar: Obx(() => controller.isLoading.value
            ? Helper.platformProgressWidget()
            : CustomButton(
                marginLeft: Dimensions.px20.w,
                marginRight: Dimensions.px20.w,
                marginBottom: Dimensions.px20.h,
                height: Dimensions.px50.h,
                btnColor: Colors.blue,
                fontWeight: FontWeight.w500,
                text: AppString.login,
                fontSize: Dimensions.px18.sp,
                borderRadius: 8.0,
                onTap: () {
                  controller.checkEmailAfterButtonPress();
                  controller.checkPassAfterButtonPress();
                  Helper.dismissKeyboard(context);
                  if (_formKey.currentState!.validate()) {
                    controller.login();
                  }
                },
              )),
        body: Padding(
          padding: EdgeInsets.all(Dimensions.px20.r),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                  Center(
                    child: CircleAvatar(
                      radius: Dimensions.px50.r,
                      backgroundImage: const AssetImage(AppIcons.companyLogo),
                    ),
                  ),
                  SizedBox(height: Dimensions.px10.h),
                  // No need for Obx here since it doesn't use any observable
                  const Center(child: Text(AppString.login)),
                  SizedBox(height: Dimensions.px10.h),
                  // No need for Obx here since it doesn't use any observable
                  const Text(AppString.userEmail),
                  SizedBox(height: Dimensions.px8.h),
                  Obx(() {
                    return CustomTextField(
                      errorText: controller.isEmailVal.value
                          ? null
                          : controller.emailError.value,
                      textInputType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {
                        if (controller.buttonPressed.value) {
                          controller.checkEmailAfterButtonPress();
                        } else {
                          controller.checkm();
                        }
                      },

                      //  label: AppString.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppString.enterEmail;
                        }
                        if (!GetUtils.isEmail(value)) {
                          return AppString.enterValidEmail;
                        }
                        return null;
                      },
                    );
                  }),
                  SizedBox(height: Dimensions.px10.h),
                  const Text(AppString.password),
                  SizedBox(height: Dimensions.px8.h),
                  // Wrap only the password field in Obx
                  Obx(
                    () =>
                     CustomTextField(
                      errorText: controller.isPassVal.value
                          ? null
                          : controller.passError.value,
                      onChanged: (value) {
                        if (controller.buttonPressed.value) {
                          controller.checkPassAfterButtonPress();
                        } else {
                          controller.checkp();
                        }
                      },
                      isPassword: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppString.enterPassword;
                        }
                        if (value.length < 6) {
                          return AppString.enterValidPassword;
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
