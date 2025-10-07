import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/core/constants/app_image_urls.dart';
import 'package:ecom/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthSocialButtons extends StatelessWidget {
  const AuthSocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey),
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Image(
              height: AppSizes.iconMd.h,
              width: AppSizes.iconMd.w,
              image: AssetImage(AppImageUrls.tGoogleLogo),
            ),
          ),
        ),
        SizedBox(width: AppSizes.spaceBtwItems.w),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey),
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Image(
              height: AppSizes.iconMd.h,
              width: AppSizes.iconMd.w,
              image: AssetImage(AppImageUrls.tFacebookLogo),
            ),
          ),
        ),
      ],
    );
  }
}
