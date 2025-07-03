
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
 // final isLoading = false.obs;

  final isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }


  // Future<void> login() async {
  //   final email = emailController.text.trim();
  //   final password = passwordController.text.trim();
  //
  //   if (email.isEmpty || !GetUtils.isEmail(email)) {
  //     showErrorSnackBar( message: AppString.enterValidEmail);
  //     return;
  //   }
  //
  //   if (password.length < 6) {
  //     showErrorSnackBar( message: AppString.enterValidPassword);
  //     return;
  //   }
  //
  //    showLoader();
  //   try {
  //      LoginResponse success = await loginService.loginUser(
  //       emailController.text,
  //       passwordController.text,
  //     );
  //
  //     hideLoader();
  //
  //     if (success.user != null) {
  //       emailController.clear();
  //       passwordController.clear();
  //       Get.offAll(() => const HomeView());
  //       // Get.snackbar('Success', 'Login Successful',
  //       //     snackPosition: SnackPosition.BOTTOM,
  //       //     backgroundColor: Colors.green,
  //       //     colorText: Colors.white);
  //     } else {
  //       showErrorSnackBar( message: AppString.invalidEmailOrPassword);
  //     }
  //   } catch (e) {
  //     showErrorSnackBar( message: e.toString());
  //   } finally {
  //     hideLoader();
  //   }
  // }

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
      final LoginResponse? response = await loginService.loginUser(email, password);

      if (response != null && response.data?.tokens?.access?.token != null) {
        // Save to shared prefs
        _preferences.setAccessToken(response.data?.tokens?.access?.token ?? "");
        _preferences.setRefreshToken(response.data?.tokens?.access?.token ?? "");
        _preferences.setUserRole(response.data?.user?.userRole ?? "");
        _preferences.setUserName(response.data?.user?.userName ?? "");
        _preferences.setUserEmail(response.data?.user?.email ?? "");
        _preferences.setUserMobileNumber(response.data?.user?.phone ?? "");
        // _preferences.setUserProfileImage(response.data?.user?.profileImage ?? "");

        _preferences.setUserOrganizationId(response.data?.user?.companyId ?? "");

        emailController.clear();
        passwordController.clear();

        final role = response.data?.user?.userRole?.toUpperCase() ?? "";

        if (role == 'USER') {
          Get.offAll(() => const ProfilePage()); // 👈 redirect to ProfilePage
        } else {
          Get.offAll(() => const HomeView());    // 👈 admin/superadmin dashboard
        }
      } else {
        showErrorSnackBar(message: response?.message ?? AppString.defaultErrorMessage);
        AppLogger.log("Login failed: missing data or token.");
      }
    } catch (e) {
      showErrorSnackBar(message: e.toString());
      AppLogger.logError("Unexpected login error: $e");
    } finally {
      hideLoader();
    }
  }


  // Future<void> login() async {
  //   final email = emailController.text.trim();
  //   final password = passwordController.text.trim();
  //
  //   if (email.isEmpty || !GetUtils.isEmail(email)) {
  //     showErrorSnackBar(message: AppString.enterValidEmail);
  //     return;
  //   }
  //
  //   if (password.length < 6) {
  //     showErrorSnackBar(message: AppString.enterValidPassword);
  //     return;
  //   }
  //
  //   showLoader();
  //
  //   try {
  //     final LoginResponse? response = await loginService.loginUser(email, password);
  //
  //     if (response != null && response.data?.tokens?.access?.token != null) {
  //        _preferences.setAccessToken(response.data?.tokens?.access?.token ?? "") ;
  //        _preferences.setRefreshToken(response.data?.tokens?.access?.token ?? "");
  //        _preferences.setUserRole(response.data?.user?.userRole ?? "");
  //       emailController.clear();
  //       passwordController.clear();
  //
  //        _preferences.setUserName(response.data?.user?.userName ?? "");
  //        _preferences.setUserEmail(response.data?.user?.email ?? "");
  //        //_preferences.setUserProfileImage(response.data?.user?.profileImage ?? "");
  //
  //        emailController.clear();
  //        passwordController.clear();
  //       Get.offAll(() => const HomeView());
  //     } else {
  //       showErrorSnackBar(message:response?.message ?? AppString.defaultErrorMessage );
  //
  //       // If null or missing token, assume error already shown in service
  //       AppLogger.log("Login failed:  missing");
  //     }
  //   } catch (e) {
  //     showErrorSnackBar(message: e.toString());
  //     AppLogger.logError("Unexpected login error: $e");
  //   } finally {
  //     hideLoader();
  //   }
  // }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}


