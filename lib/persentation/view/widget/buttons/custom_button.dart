import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
   const CustomButton(
      {required this.text,
      this.fontWeight = FontWeight.w200,
      this.textColor = Colors.white,
      this.btnColor = Colors.green,
     required this.fontSize,
      this.height,
      this.width,
      this.borderRadius = 0,
      this.marginBottom = 0,
      this.marginLeft = 0,
      this.marginRight = 0,
      this.marginTop = 0,
      this.onTap,
      super.key,
      this.borderColor = Colors.transparent});

  final double fontSize;
  final String text;
  final FontWeight fontWeight;
  final Color textColor;
  final Color btnColor;
  final double borderRadius;
  final Color borderColor;
  final double? width;
  final double? height;

  final double marginTop;
  final double marginLeft;
  final double marginRight;
  final double marginBottom;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height ?? Dimensions.px10.h,
        width: width,
        margin: EdgeInsets.only(
            left: marginLeft,
            top: marginTop,
            right: marginRight,
            bottom: marginBottom),
        decoration: BoxDecoration(
            color: btnColor,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(borderRadius)),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
                fontSize: fontSize, fontWeight: fontWeight, color: textColor),
          ),
        ),
      ),
    );
  }
}
