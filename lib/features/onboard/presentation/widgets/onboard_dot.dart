import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/utils/helpers/helper_functions.dart';
import 'package:ecom/features/onboard/presentation/controllers/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardDot extends StatelessWidget {
  const OnboardDot({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Provider.of<OnboardingController>(
      context,
      listen: false,
    );

    return Positioned(
      bottom: kBottomNavigationBarHeight + 25.h,
      left: AppSizes.defaultSpace,
      child: SmoothPageIndicator(
        controller: controller.pageController,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: isDark ? AppColors.white : AppColors.dark,
          dotHeight: 6.h,
        ),
      ),
    );
  }
}
