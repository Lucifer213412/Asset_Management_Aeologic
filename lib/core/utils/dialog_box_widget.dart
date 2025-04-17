import 'package:assest_managment/core/constants/font_weight_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class DialogsBox {

  static Future<void> showDeleteSelectedDialog(
      { required BuildContext context, required String name,
  required String title,
  required String subtitle,
        required Function()? onConfirm,
        required Function()? onCancel,
      })
 async {
    Get.defaultDialog(
      barrierDismissible: false,
        title: "${AppString.deleteAllAlert} $title",
        middleText: "${AppString.deleteAlertMessage} $title $name?",
        textCancel: AppString.cancel,
        textConfirm: AppString.deleteAllAlert,
        confirmTextColor: Colors.white,
        onConfirm: onConfirm,
        onCancel: onCancel
    );
  }

  static Future<void> showDeleteAllDialog({required BuildContext context,required Function()? onConfirm,
    required Function()? onCancel,
    required String title,
    required String subtitle,
  }) async{
    Get.defaultDialog(
        title: "${AppString.deleteAllAlert} $title",
        middleText: "${AppString.deleteAlertMessage} $title?",
        textCancel: AppString.cancel,
        textConfirm: AppString.deleteAllAlert,
        confirmTextColor: Colors.white,
        onConfirm: onConfirm,
        onCancel: onCancel
    );
  }
}
