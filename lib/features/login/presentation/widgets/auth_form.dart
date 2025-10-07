import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/features/signup/presentation/pages/signup_screen.dart';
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
                  onPressed: () {},
                  child: Text(AppTexts.tForgetPassword),
                ),
              ],
            ),
            SizedBox(height: AppSizes.spaceBtwSections),

            // Sign in
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                onPressed: () {},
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
}
