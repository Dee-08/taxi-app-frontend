import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/theme/app_text_theme.dart';

class AppTheme {
  static ThemeData normal = ThemeData.light().copyWith(
    textTheme: AppTextTheme.texts,
    scaffoldBackgroundColor: AppColor.white,
  );
}
