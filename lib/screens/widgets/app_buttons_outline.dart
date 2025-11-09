import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';

class AppButtonsOutline extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color borderColor;
  final Color textColor;
  const AppButtonsOutline({
    super.key,
    required this.onPressed,
    required this.text,
    this.borderColor = AppColor.primary,
    this.textColor = AppColor.white,
    TextStyle? style,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor,
            width: 1,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style: context.textTheme.titleSmall?.copyWith(
              color: AppColor.primary,
            ),
          ),
        ),
      ),
    );
  }
}
