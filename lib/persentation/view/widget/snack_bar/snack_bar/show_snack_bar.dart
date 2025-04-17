import 'package:flutter/material.dart';
import 'package:get/get.dart';


showSuccessSnackBar(
    {required String message,}) {
  Get.snackbar("Success", message,snackPosition: SnackPosition.BOTTOM);
}
showErrorSnackBar(
    {required String message,}) {
  Get.snackbar("Error", message,snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red,
      colorText: Colors.white);
}


