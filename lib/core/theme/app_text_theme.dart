import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';

class AppTextTheme {
  static final texts = TextTheme(
    titleSmall: TextStyle(
      fontFamily: FontFamily.poppins,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    titleLarge: TextStyle(
      fontFamily: FontFamily.poppins,
      fontSize: 24,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontFamily.poppins,
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontFamily.poppins,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontFamily: FontFamily.poppins,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
  );
}
