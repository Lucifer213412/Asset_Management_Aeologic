import 'dart:io';
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin Helper {
  // static Future<String> getDeviceId() async {
  //   String deviceId = await FlutterUdid.consistentUdid;
  //   return deviceId;
  // }

  // static void showSnackBar(
  //     {required String title, required String message}) async
  // {
  //   Get.closeCurrentSnackbar();
  //   Get.showSnackbar(GetSnackBar(
  //     backgroundColor: Colors.blue,
  //     title: title,
  //     titleText: Text(
  //       title,
  //       style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(color: Colors.white),
  //     ),
  //     message: message,
  //     messageText: Text(
  //       message,
  //       style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(color: Colors.white),
  //     ),
  //     duration: const Duration(seconds: 3),
  //   ));
  //
  // }
  static  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  static Widget platformProgressWidget() {
    return SizedBox(
      height: Dimensions.px56,
      child: Center(
        child: CircularProgressIndicator.adaptive(
          backgroundColor:
          Platform.isIOS ? Colors.blue : Colors.blue.shade50,
          strokeWidth: 4.0,
          valueColor: AlwaysStoppedAnimation<Color>(Platform.isAndroid ? Colors.blue : Colors.blue.shade50,),
        ),
      ),
    );}


  static void dismissKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }
}
