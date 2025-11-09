import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';
import 'package:taxi_app/screens/widgets/app_buttons_filled.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: context.screenSize.height,
              width: context.screenSize.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/map.png"),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppColor.mapOverlay.withValues(alpha: 0.5),
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 197,
              left: 26,
              right: 26,
              child: Container(
                padding: EdgeInsets.all(20),
                width: 340,
                height: 459,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColor.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.primary.withValues(alpha: 0.08),
                            ),
                          ),
                          Container(
                            width: 94,
                            height: 94,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.primary.withValues(alpha: 0.15),
                            ),
                          ),
                          Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.primary.withValues(alpha: 0.35),
                            ),
                          ),
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.primary.withValues(alpha: 0.8),
                            ),
                          ),

                          Icon(
                            Icons.location_on,
                            size: 28,
                            color: AppColor.iconBlack,
                          ),
                        ],
                      ),
                    ),

                    50.getHeightWhiteSpacing,
                    Text(
                      "Enable your Location",
                      style: context.textTheme.titleLarge?.copyWith(
                        color: AppColor.textBlack,
                      ),
                    ),
                    10.getHeightWhiteSpacing,
                    Text(
                      "Choose your location to start finding requests around you",
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: AppColor.base,
                      ),
                    ),
                    30.getHeightWhiteSpacing,
                    AppButtonsFilled(
                      onPressed: () {
                        Navigator.pushNamed(context, "welcome");
                      },
                      text: "Use my location",
                    ),
                    20.getHeightWhiteSpacing,
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, "welcome");
                      },
                      child: Container(
                        height: 54,
                        width: context.screenSize.width,
                        color: Colors.transparent,
                        child: Text(
                          "Skip",
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleSmall?.copyWith(
                            color: AppColor.base,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
