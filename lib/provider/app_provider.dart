import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:taxi_app/provider/onboarding_provider.dart';
import 'package:taxi_app/provider/splash_provider.dart';

class AppProvider {
  List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => SplashProvider()),
    ChangeNotifierProvider(create: (_) => OnboardingProvider()),
  ];
}
