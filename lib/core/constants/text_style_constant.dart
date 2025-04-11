import 'package:flutter/material.dart';

import 'color_constant.dart';


class AppFontWeight {
  static const FontWeight fontBlack = FontWeight.w900;
  static const FontWeight fontExtraBold = FontWeight.w800;
  static const FontWeight fontBold = FontWeight.w700;
  static const FontWeight fontSemiBold = FontWeight.w600;
  static const FontWeight fontRegular = FontWeight.w500;
  static const FontWeight font1Regular = FontWeight.w400;
  static const FontWeight fontLight = FontWeight.w300;
}

mixin AppTextStyle{

  static TextStyle axiformaBold30Text = const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 30,
      fontFamily: 'AxiformaB',
      color: AppColors.blackColor,
      fontStyle: FontStyle.normal
  );
  static TextStyle axiformaBold28Text = const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 28,
      fontFamily: 'AxiformaB',
      color: AppColors.blackColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaBoldWhite45Text = const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 45,
      fontFamily: 'AxiformaB',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumGreyFive24Text = const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 24,
      fontFamily: 'AxiformaM',
      color: AppColors.greyFiveColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumBlack18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaM',
      color: AppColors.blackColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumBlack17Text = const TextStyle(
      fontSize: 17,
      fontFamily: 'AxiformaM',
      color: AppColors.blackColor,
      fontStyle: FontStyle.normal
  );


  static TextStyle axiformaMediumWhite18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaM',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumGrey18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaM',
      color: AppColors.lightGreyColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumGrey12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.lightGreyColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumBlackTwo20Text = const TextStyle(
      fontSize: 20,
      fontFamily: 'AxiformaM',
      color: AppColors.blackTwoColor,
      fontStyle: FontStyle.normal
  );
  static TextStyle axiformaSemiBoldBlackFive40Text = const TextStyle(
      fontSize: 40,
      fontFamily: 'AxiformaSB',
      color: AppColors.blackFiveColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaSemiBoldBlackFive20Text = const TextStyle(
      fontSize: 20,
      fontFamily: 'AxiformaSB',
      color: AppColors.blackFiveColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaSemiBoldBlack40Text = const TextStyle(
      fontSize: 40,
      fontFamily: 'AxiformaSB',
      color: AppColors.blackTwoColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaBoldBlackTwo22Text = const TextStyle(
      fontSize: 22,
      fontFamily: 'AxiformaB',
      color: AppColors.blackTwoColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumBlackThree18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaM',
      color: AppColors.blackThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaMediumDelete16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaM',
      color: AppColors.deleteColor,
      fontStyle: FontStyle.normal
  );
  static TextStyle typrThreeColor18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaM',
      color: AppColors.typeThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typrThreeColor14Text = const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaM',
      color: AppColors.typeThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typrThreeColor13Text = const TextStyle(
      fontSize: 13,
      fontFamily: 'AxiformaM',
      color: AppColors.typeThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeFourColorBold20Text =  const TextStyle(
      fontSize: 20,
      fontFamily: 'AxiformaB',
      fontWeight: FontWeight.bold,
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle orderItemColor16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaR',
      color: AppColors.orderItemColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typrFourColor16Text =  const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaB',
      fontWeight: FontWeight.bold,
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaWhite12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeFour12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle semiBoldTypeFour16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle semiBoldWhite16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeThreeColorSemiBold18Text =  const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeThreeColorSemiBold16Text =  const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeThreeColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeFourColorSemiBold18Text =  const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeFourColorSemiBold16Text =  const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle typeFourColorSemiBold14Text =  const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeFourColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle whiteSemiBold16Text =  const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.fontSemiBold
  );

  static TextStyle whiteBold16Text =  const TextStyle(
    fontSize: 16,
    fontFamily: 'AxiformaB',
    color: AppColors.whiteColor,
    fontStyle: FontStyle.normal,
    fontWeight: AppFontWeight.fontBold,
  );

  static TextStyle whiteBold16DarkText =  const TextStyle(
    fontSize: 16,
    fontFamily: 'AxiformaB',
    color: AppColors.deleteColor,
    fontStyle: FontStyle.normal,
    fontWeight: AppFontWeight.fontBold,
  );

  static TextStyle orderItemColor12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.orderItemColor,
      fontStyle: FontStyle.normal,
    fontWeight: AppFontWeight.fontRegular
  );

  static TextStyle menuStringColor12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.menuStringColor,
      fontStyle: FontStyle.normal,
      fontWeight: AppFontWeight.fontRegular
  );

  static TextStyle orderItemColor18Text = const TextStyle(
      fontSize: 18,
      fontFamily: 'AxiformaB',
      color: AppColors.orderItemColor,
      fontStyle: FontStyle.normal,
    fontWeight: AppFontWeight.fontBold
  );

  static TextStyle axiformaBold20Text = const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 20,
      fontFamily: 'AxiformaB',
      color: AppColors.blackColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle semiBoldTypeSix16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeSixColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle semiBoldTypeSeven14Text = const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaSB',
      color: AppColors.typeSevenColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle axiformaWhiteBold12Text = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal,
    fontWeight: FontWeight.bold
  );

  static TextStyle axiformaWhiteBold12DarkText = const TextStyle(
      fontSize: 12,
      fontFamily: 'AxiformaM',
      color: AppColors.deleteColor,
      fontStyle: FontStyle.normal,
    fontWeight: FontWeight.bold
  );

  static TextStyle axiformaWhiteBold14Text = const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaM',
      color: AppColors.whiteColor,
      fontStyle: FontStyle.normal,
    fontWeight: FontWeight.normal
  );

  static TextStyle axiformaDarkBold14Text = const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaM',
      color: AppColors.deleteColor,
      fontStyle: FontStyle.normal,
    fontWeight: FontWeight.normal
  );

  static TextStyle mediumTypeEight16Text = const TextStyle(
      fontSize: 16,
      fontFamily: 'AxiformaM',
      color: AppColors.typeEightColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle mediumGreyFive14Text = const TextStyle(
      fontSize: 14,
      fontFamily: 'AxiformaSB',
      color: AppColors.greyFiveColor,
      fontStyle: FontStyle.normal
  );

  static TextStyle semiBold14DeleteText =  const TextStyle(
    fontSize: 14,
    fontFamily: 'AxiformaSB',
    color: AppColors.deleteColor,
    fontStyle: FontStyle.normal,
    fontWeight: AppFontWeight.fontBold,
  );

}