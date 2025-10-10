import 'package:ecom/core/common/common_elevated_button.dart';
import 'package:ecom/core/common/common_padding.dart';
import 'package:ecom/core/constants/app_image_urls.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/features/auth/login/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: CommonPadding(
        child: SizedBox(
          width: 1.sw,
          child: Column(
            children: [
              LottieBuilder.asset(
                AppImageUrls.emailVerificationAnimation,
                width: 0.6.sw,
              ),
              SizedBox(height: AppSizes.spaceBtwSections),

              // Title and subtitle
              Text(
                AppTexts.confirmEmail,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: AppSizes.spaceBtwItems),
              Text(AppTexts.confirmEmailSubTitle),
              SizedBox(height: AppSizes.spaceBtwSections),

              // Verify and resend
              CommonElevatedButton(
                text: AppTexts.tContinue,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
              SizedBox(height: AppSizes.spaceBtwItems),

              SizedBox(
                width: double.maxFinite,
                child: TextButton(
                  onPressed: () {
                    //TODO: resend email function
                  },
                  child: Text(AppTexts.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
