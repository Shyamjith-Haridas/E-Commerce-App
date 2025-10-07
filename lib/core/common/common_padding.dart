import 'package:ecom/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class CommonPadding extends StatelessWidget {
  const CommonPadding({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppSizes.appBarHeight,
        left: AppSizes.defaultSpace,
        right: AppSizes.defaultSpace,
        bottom: AppSizes.defaultSpace,
      ),
      child: child,
    );
  }
}
