import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color_constant.dart';
import 'font_family.dart';
import 'font_weight_constant.dart';

class AppTextStyles {

  // ----------------   SMALL SIZE FONT ---------------------------//


  static TextStyle bold36InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(36),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.boldFont);
  }

  static TextStyle semiBold20InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(20),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle mediumFont20InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(20),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle boldFont18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.boldFont);
  }

  static TextStyle boldFont16InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(16),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle boldFont14InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(14),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle mediumFont16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle regularFont16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regularFont12InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(12),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle semiBoldFont16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle semiBold14InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle semiBoldFont22InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(22),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle regular16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle semiBold16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle semi22InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(22),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle semi24InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(24),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle regularFont18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle semiBoldFont18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle regularFont20InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(20),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle semiBoldFont20InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(20),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle regular14InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular14EmojiInterText(Color color) {
    return TextStyle(
        fontFamilyFallback: const [
          'Apple Color Emoji',
          'Noto Color Emoji',
        ],
        fontSize: ScreenUtil().setSp(14),
        // fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular18InterUnderLineText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        decoration: TextDecoration.underline,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle medium14InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium15InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(15),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium12InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(12),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium10InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(10),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium16InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium20InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(20),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle medium18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle regular12InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(12),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular10InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(10),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle bold24InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(24),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.boldFont);
  }

  static TextStyle bold10InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(10),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle bold12InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(12),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle bold16InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(16),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle bold18InterText(Color color) {
    return TextStyle(
      fontSize: ScreenUtil().setSp(18),
      fontFamily: FontFamily.inter,
      color: color,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.boldFont,
    );
  }

  static TextStyle semiBold12InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(12),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  /// Axiforma
  static TextStyle blackFont35AxiformaText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(35),
        height: 1.2,
        fontFamily: FontFamily.axiforma,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.boldFont);
  }

  static TextStyle regular16AxiformaText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(16),
        fontFamily: FontFamily.axiforma,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular14AxiformaText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.axiforma,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  static TextStyle regular12AxiformaText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(12),
        fontFamily: FontFamily.axiforma,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.regularFont);
  }

  /// Axiforma
  static TextStyle blackFont40AxiformaText(Color color) {
    return TextStyle(
        fontSize: 35,
        height: 1.2,
        fontFamily: FontFamily.axiforma,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.boldFont);
  }


  static TextStyle boldItalicFont18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.italic,
        fontWeight: AppFontWeight.boldFont);
  }

  static TextStyle semiBoldItalicFont18InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(18),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.italic,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle semiBoldItalic14InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.italic,
        fontWeight: AppFontWeight.semiBoldFont);
  }

  static TextStyle medium14ItalicInterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(14),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.italic,
        fontWeight: AppFontWeight.mediumFont);
  }

  static TextStyle semiBold8InterText(Color color) {
    return TextStyle(
        fontSize: ScreenUtil().setSp(8),
        fontFamily: FontFamily.inter,
        color: color,
        fontStyle: FontStyle.normal,
        fontWeight: AppFontWeight.semiBoldFont);
  }
}
