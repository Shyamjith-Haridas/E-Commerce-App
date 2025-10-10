import 'package:ecom/features/auth/login/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';

class OnboardingController extends ChangeNotifier {
  final PageController pageController = PageController();
  int currentPage = 0;
  static const int totalPages = 3;

  void updatePageIndex(int index) {
    currentPage = index;
    debugPrint(currentPage.toString());
    notifyListeners();
  }

  void nextPage(BuildContext context) {
    if (currentPage < totalPages - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      navigateToNextScreen(context);
    }
  }

  void skipOnboarding() {
    pageController.jumpToPage(totalPages - 1);
  }

  void navigateToNextScreen(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
