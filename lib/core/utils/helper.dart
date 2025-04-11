import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

mixin Helper {
  // static Future<String> getDeviceId() async {
  //   String deviceId = await FlutterUdid.consistentUdid;
  //   return deviceId;
  // }

  static void showSnackBar(
      {required String title, required String message}) async {
    Get.closeCurrentSnackbar();
    Get.showSnackbar(GetSnackBar(
      title: title,
      message: message,
      duration: const Duration(seconds: 3),
    ));
  }

  static void dismissKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }
}
