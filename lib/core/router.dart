import 'package:flutter/material.dart';
import 'package:taxi_app/screens/screens.dart';

class AppRouter {
  Map<String, WidgetBuilder> routes = {
    "splash": (BuildContext context) => Splash(),
    "onboarding": (BuildContext context) => Onboarding(),
    "login": (BuildContext context) => LogIn(),
    "signup": (BuildContext context) => SignUp(),
    "welcome": (BuildContext context) => WelcomePage(),
    "map": (BuildContext context) => MapPage(),
  };
}
