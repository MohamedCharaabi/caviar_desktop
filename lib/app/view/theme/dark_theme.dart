import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:cavair_descktop/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final darkTheme = ThemeData.dark(useMaterial3: true).copyWith(
  scaffoldBackgroundColor: AppColors.scaffoldDark,
  cardColor: AppColors.cardColorDark,
  primaryColor: AppColors.primaryColorDark,
  cardTheme: const CardTheme(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(12),
      ),
    ),
  ),
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    error: AppColors.error,
    surface: AppColors.surface,
  ),
  buttonTheme: const ButtonThemeData(
    buttonColor: AppColors.buttonColorDark,
    textTheme: ButtonTextTheme.primary,
  ),
  textTheme: TextTheme(
    titleSmall: TextStyle(
      fontFamily: AppStrings.fontBarlow,
      color: AppColors.textDark,
      fontSize: 20.sp,
      fontWeight: FontWeight.w500,
    ),
    titleMedium: TextStyle(
      color: AppColors.textDark,
      fontSize: 24.sp,
      fontWeight: FontWeight.w500,
    ),
    titleLarge: TextStyle(
      fontFamily: AppStrings.fontBarlow,
      color: AppColors.textDark,
      fontSize: 28.sp,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: TextStyle(
      fontFamily: AppStrings.fontBarlow,
      color: AppColors.textDark,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      fontFamily: AppStrings.fontBarlow,
      color: AppColors.textDark,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      fontFamily: AppStrings.fontBarlow,
      color: AppColors.textDark,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
    ),
  ),
);
