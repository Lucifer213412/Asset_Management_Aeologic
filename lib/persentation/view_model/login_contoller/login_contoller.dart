import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/data/service/auth_service.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/persentation/view/home/ui/home_view.dart';
import 'package:assest_managment/persentation/view/profle/ui/profile_view.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends BaseController {
  AuthService loginService = AuthService();
  final SharedPreference _preferences = SharedPreference();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Rx<bool> isEmailVal = Rx(true);
  Rx<bool> isPassVal = Rx(true);
  Rx<bool> permanentPassError = Rx(false);
  Rx<bool> buttonPressed = Rx(false);
  Rx<bool> permanentEmailError = Rx(false);
  Rx<String> emailError = RxString('');
  Rx<String> passError = RxString('');

  final isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void checkemail(String email) {
    if (email.length > 30) {
      isEmailVal.value = false;
      emailError.value = 'Email must be at less than 30 characters';
      permanentEmailError.value = false;
    } else {
      isEmailVal.value = true;
      emailError.value = '';
      permanentEmailError.value = true;
    }
  }

  void checkpass(String pass) {
    if (pass.length > 20) {
      isPassVal.value = false;
      passError.value = 'Password must be less than 20 characters';
      permanentPassError.value = false;
    } else {
      isPassVal.value = true;
      passError.value = '';
      permanentPassError.value = true;
    }
  }

  dynamic checkmailAfterButtonPress(String email) {
    if (email.isEmpty) {
      isEmailVal.value = false;
      emailError.value = 'Email is required';
      permanentPassError.value = true;
      buttonPressed.value = true;

      return;
      // Set email error message
    } else if (email.length < 5 ||
        !email.contains('@') ||
        !email.contains('.') ||
        !email.contains('com')) {
      isEmailVal.value = false;
      emailError.value = 'Email is invalid please enter valid email';
      permanentPassError.value = true;
      buttonPressed.value = true;

      return;
      // Reset loading state
    } else if (email.length > 23) {
      isEmailVal.value = false;
      emailError.value =
          'Email is invalid please enter valid email less than 23';
      permanentPassError.value = true;
      buttonPressed.value = true;

      return;
      // Reset loading state
    } else {
      isEmailVal.value = true; // Set email validation state to true
      emailError.value = '';
      permanentPassError.value = false;
      buttonPressed.value = true;

      return;
      // Reset email error message
    }
  }

  dynamic checkpassAfterButtonPress(String password) {
    if (password.isEmpty) {
      isPassVal.value = false;
      passError.value = "Password is required";
      permanentPassError.value = true;
      buttonPressed.value = true;

      return; // Reset loading state
    } else if (password.length < 6) {
      isPassVal.value = false;
      passError.value = 'Password must be least 6 character';
      permanentPassError.value = true;
      buttonPressed.value = true;

      return; // Reset loading state
    } else if (password.length > 20) {
      isPassVal.value = false;
      passError.value = 'Password must be less than 20 character';
      permanentPassError.value = true;
      buttonPressed.value = true;

      return;
    } // Reset loading state
    isPassVal.value = true;
    passError.value = "";
    permanentPassError.value = false;
    buttonPressed.value = true;

    return; // Reset password error message
  }

  void clearrmail() {
    isEmailVal.value = true;
    emailError.value = '';
  }

  void clearpass() {
    isPassVal.value = true;
    passError.value = '';
  }

  void checkm() {
    checkemail(emailController.text.trim());
    checkpass(passwordController.text.trim());
  }

  void checkp() {
    checkpass(passwordController.text.trim());
  }

  void checkEmailAfterButtonPress() {
    checkmailAfterButtonPress(emailController.text.trim());
  }

  void checkPassAfterButtonPress() {
    checkpassAfterButtonPress(passwordController.text.trim());
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      showErrorSnackBar(message: AppString.enterValidEmail);
      return;
    }

    if (password.length < 6) {
      showErrorSnackBar(message: AppString.enterValidPassword);
      return;
    }

    showLoader();

    try {
      final LoginResponse? response =
          await loginService.loginUser(email, password);

      if (response != null && response.data?.tokens?.access?.token != null) {
        _preferences.setAccessToken(response.data?.tokens?.access?.token ?? "");
        _preferences
            .setRefreshToken(response.data?.tokens?.access?.token ?? "");
        _preferences.setUserRole(response.data?.user?.userRole ?? "");
        _preferences.setUserName(response.data?.user?.userName ?? "");
        _preferences.setUserEmail(response.data?.user?.email ?? "");
        _preferences.setUserMobileNumber(response.data?.user?.phone ?? "");

        _preferences
            .setUserOrganizationId(response.data?.user?.companyId ?? "");

        emailController.clear();
        passwordController.clear();

        final role = response.data?.user?.userRole?.toUpperCase() ?? "";

        if (role == 'USER') {
          Get.offAll(() => const ProfilePage());
        } else {
          Get.offAll(() => const HomeView());
        }
      } else {
        showErrorSnackBar(
            message: response?.message ?? AppString.defaultErrorMessage);
        AppLogger.log("Login failed: missing data or token.");
      }
    } catch (e) {
      showErrorSnackBar(message: e.toString());
      AppLogger.logError("Unexpected login error: $e");
    } finally {
      hideLoader();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
