import 'package:ecom/features/onboard/presentation/controllers/onboarding_controller.dart';
import 'package:ecom/features/onboard/presentation/widgets/onboard_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingController(),
      child: OnboardView(),
    );
  }
}
