import 'package:ecom/core/constants/app_image_urls.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/features/onboard/presentation/controllers/onboarding_controller.dart';
import 'package:ecom/features/onboard/presentation/widgets/onboard_dot.dart';
import 'package:ecom/features/onboard/presentation/widgets/onboard_next_button.dart';
import 'package:ecom/features/onboard/presentation/widgets/onboard_pages.dart';
import 'package:ecom/features/onboard/presentation/widgets/onboard_skip_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardView extends StatefulWidget {
  const OnboardView({super.key});

  @override
  State<OnboardView> createState() => _OnboardViewState();
}

class _OnboardViewState extends State<OnboardView> {
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<OnboardingController>(
      context,
      listen: false,
    );

    return Scaffold(
      body: Stack(
        children: [
          // Horizontal scrollbale pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndex,
            children: [
              OnboardPages(
                image: AppImageUrls.tOnBoardingImage1,
                title: AppTexts.tOnBoardingTitle1,
                subtitle: AppTexts.tOnBoardingSubTitle1,
              ),
              OnboardPages(
                image: AppImageUrls.tOnBoardingImage2,
                title: AppTexts.tOnBoardingTitle2,
                subtitle: AppTexts.tOnBoardingSubTitle2,
              ),
              OnboardPages(
                image: AppImageUrls.tOnBoardingImage3,
                title: AppTexts.tOnBoardingTitle3,
                subtitle: AppTexts.tOnBoardingSubTitle3,
              ),
            ],
          ),

          // Skip
          OnboardSkipButton(),

          // Dot
          OnboardDot(),

          // Next
          OnboardNextButton(),
        ],
      ),
    );
  }
}
