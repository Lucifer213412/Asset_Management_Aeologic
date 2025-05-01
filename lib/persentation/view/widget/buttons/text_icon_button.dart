import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';


class TextIconButton extends StatelessWidget {
  const TextIconButton(
      {required this.text,
      required this.icon,
      this.fontWeight = FontWeight.w200,
      this.textColor = Colors.white,
      this.btnColor = Colors.green,
        required this.fontSize,
      this.height = 10,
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
  final double height;
  final String icon;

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
        height: height,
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              (icon == '') ? const SizedBox.shrink() : SvgPicture.asset(icon),
              (icon == '')
                  ? const SizedBox.shrink()
                  : SizedBox(
                      width: Dimensions.px15.w,
                    ),
              Text(
                text,
                style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                    color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
