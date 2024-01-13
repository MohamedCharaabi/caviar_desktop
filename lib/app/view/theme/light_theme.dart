import 'package:flutter/material.dart';

final lightTheme = ThemeData.light(useMaterial3: true).copyWith(
  scaffoldBackgroundColor: Colors.white,
  cardColor: Colors.white,
  primaryColor: Colors.black,
  colorScheme: const ColorScheme.light(
    primary: Color(0xffD62D2E),
    secondary: Color(0xffFCBD12),
    error: Color(0xffD62D2E),
  ),
  buttonTheme: const ButtonThemeData(
    buttonColor: Color(0xffFCBD12),
    textTheme: ButtonTextTheme.primary,
  ),
  textTheme: const TextTheme(
    titleSmall: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      color: Colors.black,
      fontSize: 28,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: TextStyle(
      color: Colors.black,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      color: Colors.black,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      color: Colors.black,
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ),
  ),
);
