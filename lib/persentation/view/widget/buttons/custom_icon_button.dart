import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton(
      {required this.icon,
      this.fontWeight = FontWeight.w200,
      this.iconColor,
      this.btnColor = Colors.green,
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

  final FontWeight fontWeight;

  final Color btnColor;
  final Color? iconColor;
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
          child: SvgPicture.asset(icon,
              colorFilter:  ColorFilter.mode(iconColor ?? Colors.transparent, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
