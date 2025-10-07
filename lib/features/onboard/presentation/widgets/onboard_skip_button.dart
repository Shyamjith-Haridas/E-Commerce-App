import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/features/onboard/presentation/controllers/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardSkipButton extends StatelessWidget {
  const OnboardSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: kToolbarHeight,
      right: AppSizes.defaultSpace,
      child: TextButton(
        onPressed: () {
          context.read<OnboardingController>().skipOnboarding();
        },
        child: Text(AppTexts.skip),
      ),
    );
  }
}
