import 'package:ecom/app_navigation.dart';
import 'package:ecom/core/common/common_elevated_button.dart';
import 'package:ecom/core/common/common_padding.dart';
import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/core/di/locator.dart';
import 'package:ecom/features/auth/signup/presentation/pages/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class AuthFormWidget extends StatelessWidget {
  const AuthFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.spaceBtwSections),
        child: Column(
          children: [
            // Email
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: AppTexts.email,
              ),
            ),
            SizedBox(height: AppSizes.spaceBtwInputFields),

            // Password
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.security),
                labelText: AppTexts.password,
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            ),
            SizedBox(height: AppSizes.spaceBtwInputFields / 2),

            // Remember me
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    Text(AppTexts.tRememberMe),
                  ],
                ),

                TextButton(
                  onPressed: () async {
                    await resetPasswordWidget(context);
                  },
                  child: Text(AppTexts.tForgetPassword),
                ),
              ],
            ),
            SizedBox(height: AppSizes.spaceBtwSections),

            // Sign in
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AppNavigation(
                        navController: getIt<AppnavController>(),
                      ),
                    ),
                  );
                },
                child: Text(AppTexts.tLogin),
              ),
            ),
            SizedBox(height: AppSizes.spaceBtwItems.h),

            // Create account
            SizedBox(
              width: double.maxFinite,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupScreen()),
                  );
                },
                child: Text(AppTexts.tSignup),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<dynamic> resetPasswordWidget(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return CommonPadding(
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.tForgetPassword,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: AppSizes.spaceBtwSections),
                Text(
                  AppTexts.tResendEmailLink,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: AppSizes.spaceBtwInputFields),

                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.direct_right),
                    labelText: AppTexts.email,
                  ),
                ),
                SizedBox(height: AppSizes.defaultSpace),

                CommonElevatedButton(
                  text: AppTexts.submit,
                  onTap: () {
                    //TODO: verification email function
                  },
                ),
              ],
            ),
          ),
        );
      },
      backgroundColor: AppColors.white,
    );
  }
}
