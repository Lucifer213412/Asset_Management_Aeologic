import 'package:assest_managment/domain/model/create_user/create_user_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class UserController extends GetxController {
  var userList = <UserModel>[].obs;
  var isLoading = false.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  void addUser() async {
    if (!GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar("Error", "Invalid email");
      return;
    }
    if (passwordController.text.length < 6) {
      Get.snackbar("Error", "Password must be at least 6 characters");
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 3)); // simulate API
    userList.add(UserModel(
      userName: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      password: passwordController.text,
    ));
    clearFields();
    isLoading.value = false;
    Get.back();
    Get.snackbar("Success", "User added successfully");
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
