import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';
import 'package:taxi_app/provider/provider_export.dart';
import 'package:taxi_app/screens/widgets/image_widget.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    var onboardingProvider = Provider.of<OnboardingProvider>(context);
    var pages = onboardingProvider.onboardingData;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: 50,
          ),
          child: Stack(
            children: [
              PageView.builder(
                itemCount: pages.length,
                controller: onboardingProvider.pageController,
                onPageChanged: onboardingProvider.setindex,
                itemBuilder: (context, index) {
                  var page = pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 10,
                    children: [
                      50.getHeightWhiteSpacing,
                      ImageWidget(imagePath: page["image"] ?? ""),
                      10.getHeightWhiteSpacing,
                      Text(
                        page["title"] ?? "",
                        style: context.textTheme.titleLarge?.copyWith(
                          color: AppColor.textBlack,
                        ),
                      ),
                      Text(
                        page["subtitle"] ?? "",
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: AppColor.base,
                        ),
                      ),
                    ],
                  );
                },
              ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: GestureDetector(
                  onTap: () {
                    onboardingProvider.nextPage(context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    height: 86,
                    width: 86,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.primary,
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        color: AppColor.primary,

                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "Go",
                          style: context.textTheme.titleSmall?.copyWith(
                            color: AppColor.iconBlack,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, "map");
                  },
                  child: Text(
                    "Skip",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: AppColor.textBlack,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
