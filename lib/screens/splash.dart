import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxi_app/core/constants/constants.dart';
import 'package:taxi_app/core/extensions/extensions.dart';
import 'package:taxi_app/provider/provider_export.dart';
import 'package:taxi_app/screens/widgets/image_widget.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<SplashProvider>().init(context);
    return Scaffold(
      body: Container(
        height: context.screenSize.height,
        width: context.screenSize.width,
        color: AppColor.splashColor,
        child: Center(child: ImageWidget(imagePath: AppImages.logo)),
      ),
    );
  }
}
