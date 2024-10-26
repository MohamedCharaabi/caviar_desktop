import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:cavair_descktop/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final lightTheme = ThemeData.light(useMaterial3: true).copyWith(
  scaffoldBackgroundColor: AppColors.scaffoldLight,
  cardColor: AppColors.cardColorLight,
  primaryColor: AppColors.primaryColorLight,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    error: AppColors.error,
  ),
  buttonTheme: const ButtonThemeData(
    buttonColor: AppColors.buttonColorLight,
    textTheme: ButtonTextTheme.primary,
  ),
  textTheme: TextTheme(
    titleSmall: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 20.sp,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 24.sp,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 28.sp,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      color: AppColors.textLight,
      fontFamily: AppStrings.fontBarlow,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
    ),
  ),
);
