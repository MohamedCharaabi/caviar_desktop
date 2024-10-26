import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppDefaults {
  static const double padding = 15;
  static const double borderRadius = 8;
  static const double inputFieldRadius = 12;
  static const OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(AppDefaults.borderRadius),
    ),
    borderSide: BorderSide.none,
  );
  static OutlineInputBorder focusedOutlineInputBorder =
      outlineInputBorder.copyWith(
    borderSide: const BorderSide(width: 2, color: AppColors.primary),
  );
}
