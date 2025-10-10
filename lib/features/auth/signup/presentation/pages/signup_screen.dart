import 'package:ecom/core/common/common_padding.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:ecom/core/utils/helpers/helper_functions.dart';
import 'package:ecom/features/auth/signup/presentation/widgets/signup_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: CommonPadding(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Signup title
                Text(
                  AppTexts.tSignUpTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: AppSizes.spaceBtwItems),

                // Signup subtitle
                Text(
                  AppTexts.tSignUpSubTitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: AppSizes.spaceBtwSections.h),

                SignupFormWidget(isDark: isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
