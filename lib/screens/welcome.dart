import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';
import 'package:taxi_app/screens/widgets/app_buttons_filled.dart';
import 'package:taxi_app/screens/widgets/app_buttons_outline.dart';
import 'package:taxi_app/screens/widgets/image_widget.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(top: 40, right: 20, left: 20, bottom: 60),
          width: context.screenSize.width,
          height: context.screenSize.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              ImageWidget(imagePath: AppImages.welcome),
              20.getHeightWhiteSpacing,
              Text(
                "Welcome",
                style: context.textTheme.titleLarge?.copyWith(
                  color: AppColor.textBlack,
                ),
              ),

              Text(
                "Have a better sharing experience",
                style: context.textTheme.bodySmall?.copyWith(
                  color: AppColor.base,
                ),
              ),
              Spacer(),
              Column(
                children: [
                  AppButtonsFilled(onPressed: () {}, text: "Create an account"),
                  20.getHeightWhiteSpacing,
                  AppButtonsOutline(onPressed: () {}, text: "Log In"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
