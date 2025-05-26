import 'package:flutter/material.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/constants/fonts.dart';

class AppThemeData {
  static lightTheme() => ThemeData(
    fontFamily: AppFont.font,
    scaffoldBackgroundColor: AppColors.kWhite,
    primaryColor: AppColors.kPurple,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.kPurple,
      secondary: AppColors.kGrey,
      error: AppColors.kRed,
      onError: AppColors.kWhite,
      surface: AppColors.kWhite,
      onPrimary: AppColors.kGrey,
      onSecondary: AppColors.kBlack,
      onSurface: AppColors.kWhite,
      primaryContainer: AppColors.kGrey200,
    ),
  );
}
