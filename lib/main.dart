import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxi_app/core/router.dart';
import 'package:taxi_app/core/theme/themes.dart';
import 'package:taxi_app/provider/app_provider.dart';

void main() {
  runApp(
    MultiProvider(providers: AppProvider().providers, child: TaxiAppRoot()),
  );
}

class TaxiAppRoot extends StatelessWidget {
  const TaxiAppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Taxi App",
      debugShowCheckedModeBanner: false,
      routes: AppRouter().routes,
      initialRoute: "splash",
      theme: AppTheme.normal,
    );
  }
}
