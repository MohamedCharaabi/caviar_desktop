import 'package:flutter/material.dart';


final darkTheme = ThemeData.dark(useMaterial3: true).copyWith(

  scaffoldBackgroundColor: const Color(0xff252836),

  cardColor: const Color(0xff1F1D2B),

  primaryColor: Colors.white,

  cardTheme: const CardTheme(

    elevation: 0,

    shape: RoundedRectangleBorder(

      borderRadius: BorderRadius.all(

        Radius.circular(12),

      ),

    ),

  ),

  colorScheme: const ColorScheme.dark(

    primary: Color(0xffD62D2E),

    secondary: Color(0xffFCBD12),

    error: Color(0xffD62D2E),

    surface: Color(0xff1F1D2B),

  ),

  buttonTheme: const ButtonThemeData(

    buttonColor: Color(0xffFCBD12),

    textTheme: ButtonTextTheme.primary,

  ),

  textTheme: const TextTheme(

    titleSmall: TextStyle(

      fontFamily: 'Barlow',

      color: Colors.white,

      fontSize: 20,

      fontWeight: FontWeight.w500,

    ),

    titleMedium: TextStyle(

      color: Colors.white,

      fontSize: 24,

      fontWeight: FontWeight.w500,

    ),

    titleLarge: TextStyle(
      fontFamily: 'Barlow',

      color: Colors.white,

      fontSize: 28,

      fontWeight: FontWeight.w700,

    ),

    bodySmall: TextStyle(
      fontFamily: 'Barlow',

      color: Colors.white,

      fontSize: 14,

      fontWeight: FontWeight.w500,

    ),

    bodyMedium: TextStyle(
      fontFamily: 'Barlow',

      color: Colors.white,

      fontSize: 16,

      fontWeight: FontWeight.w500,

    ),

    bodyLarge: TextStyle(
      fontFamily: 'Barlow',

      color: Colors.white,

      fontSize: 18,

      fontWeight: FontWeight.w500,

    ),

  ),

);

