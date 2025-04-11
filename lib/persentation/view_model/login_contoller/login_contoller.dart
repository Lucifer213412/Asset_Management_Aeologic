
import 'package:assest_managment/persentation/view/home/ui/home_view.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';


class LoginController extends BaseController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;

  final isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }


  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar("Error", "Enter a valid email");
      return;
    }

    if (password.length < 6) {
      Get.snackbar("Error", "Password must be 6+ characters");
      return;
    }

    isLoading.value = true;

    try {
      // final result = await _apiService.login(email, password);
      //
      // if (result.containsKey('token')) {
      //   Get.offAll(() => const HomePage()); // Navigate to HomePage
      // } else {
      //   Get.snackbar("Login Failed", "Invalid credentials");
      // }
      final success = LoginService.login(
        emailController.text,
        passwordController.text,
      );

      isLoading.value = false;

      if (success) {
        emailController.clear();
        passwordController.clear();
        Get.offAll(() => const HomeView());
        // Get.snackbar('Success', 'Login Successful',
        //     snackPosition: SnackPosition.BOTTOM,
        //     backgroundColor: Colors.green,
        //     colorText: Colors.white);
      } else {
        Get.snackbar('Error', 'Invalid email or password',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Login Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}


class LoginService {
  static bool login(String email, String password) {
    return email == "test@gmail.com" && password == "123456";
  }
}
