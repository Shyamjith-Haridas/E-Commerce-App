import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/utils/helpers/helper_functions.dart';
import 'package:ecom/features/onboard/presentation/controllers/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardNextButton extends StatelessWidget {
  const OnboardNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: kBottomNavigationBarHeight,
      right: AppSizes.defaultSpace,
      child: ElevatedButton(
        onPressed: () {
          context.read<OnboardingController>().nextPage(context);
        },
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          backgroundColor: isDark ? AppColors.primary : AppColors.black,
        ),
        child: Icon(Icons.arrow_forward_ios_rounded, color: AppColors.white),
      ),
    );
  }
}
