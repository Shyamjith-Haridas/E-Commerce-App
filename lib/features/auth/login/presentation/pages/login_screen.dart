import 'package:ecom/core/common/common_divider.dart';
import 'package:ecom/core/common/common_padding.dart';
import 'package:ecom/core/common/social_buttons.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:ecom/core/utils/helpers/helper_functions.dart';
import 'package:ecom/features/auth/login/presentation/widgets/auth_form.dart';
import 'package:ecom/features/auth/login/presentation/widgets/auth_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      body: CommonPadding(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AuthHeaderWidget(),

                // Form
                AuthFormWidget(),

                // Divider
                AuthDivider(isDark: isDark),
                SizedBox(height: AppSizes.spaceBtwItems.h),

                // Footer
                AuthSocialButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
