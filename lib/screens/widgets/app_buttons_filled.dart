import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';

class AppButtonsFilled extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  const AppButtonsFilled({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor = AppColor.primary,
    this.textColor = AppColor.white,
    TextStyle? style,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style: context.textTheme.titleSmall?.copyWith(
              color: AppColor.white,
            ),
          ),
        ),
      ),
    );
  }
}
