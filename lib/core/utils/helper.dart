import 'dart:io';
import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';

mixin Helper {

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
