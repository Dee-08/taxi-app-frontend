import 'package:flutter/material.dart';
import 'package:taxi_app/core/constants/constants.dart';

class OnboardingProvider extends ChangeNotifier {
  final PageController pageController = PageController();
  int _currentPage = 0;

  List<Map<String, String>> onboardingData = [
    {
      "title": "Anywhere you are",
      "subtitle":
          "Pick you up wherever you need, delivering comfort, reliability, convenience, and a smooth travel experience every time always.",
      "image": AppImages.anywhere,
    },
    {
      "title": "At anytime",
      "subtitle":
          "Request a ride anytime, and our drivers respond quickly, ensuring dependable service, safety, convenience, and comfort no matter the hour.",
      "image": AppImages.anytime,
    },
    {
      "title": "Book your car",
      "subtitle":
          "Book your car easily and enjoy quick confirmation, professional drivers, reliable pick-ups, affordable fares, and a smooth journey every time.",
      "image": AppImages.book,
    },
  ];

  int get currentPage => _currentPage;

  void nextPage(BuildContext context) {
    if (_currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushNamed(context, "map");
    }
  }

  setindex(int index) {
    _currentPage = index;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
