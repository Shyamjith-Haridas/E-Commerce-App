import 'package:ecom/core/common/common_divider.dart' show AuthDivider;
import 'package:ecom/core/common/social_buttons.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/features/auth/verify_email/presentation/pages/verify_email_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class SignupFormWidget extends StatelessWidget {
  const SignupFormWidget({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          // Full name
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.tFullName,
              prefixIcon: Icon(Iconsax.user),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields.h),

          // E-mail
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.email,
              prefixIcon: Icon(Iconsax.direct_right),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields.h),

          // Phone number
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.tPhoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwInputFields.h),

          // Password
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.password,
              prefixIcon: Icon(Iconsax.security),
              suffixIcon: Icon(Iconsax.eye_slash),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwSections.h),

          // Signup
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VerifyEmailScreen()),
                );
              },
              child: Text(AppTexts.tSignup),
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwSections.h),

          // Divider
          AuthDivider(isDark: isDark),
          SizedBox(height: AppSizes.spaceBtwItems.h),

          // Social
          AuthSocialButtons(),
        ],
      ),
    );
  }
}
