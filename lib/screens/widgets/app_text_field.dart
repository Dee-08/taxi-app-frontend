import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';

class AppTextfield extends StatelessWidget {
  final String label;
  final String? Function(String? value)? validator;
  final TextEditingController? controller;
  final InputDecoration? decoration;

  const AppTextfield({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final defaultDecoration = InputDecoration(
      border: OutlineInputBorder(borderSide: BorderSide.none),
      hintStyle: context.textTheme.bodyMedium?.copyWith(
        color: AppColor.textFieldGray,
      ),
    );
    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.textFieldGray,
          width: 1,
          style: BorderStyle.solid,
        ),
      ),
      child: TextFormField(
        controller: controller,
        decoration: defaultDecoration.copyWith(hintText: decoration?.hintText),
        style: context.textTheme.bodyMedium?.copyWith(
          fontSize: 16,
          color: AppColor.textBlack,
        ),
        validator: validator,
      ),
    );
  }
}
