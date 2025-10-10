import 'package:ecom/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class CommonPadding extends StatelessWidget {
  const CommonPadding({
    super.key,
    this.child,
    this.left = AppSizes.defaultSpace,
    this.top = AppSizes.defaultSpace,
    this.right = AppSizes.defaultSpace,
    this.bottom = AppSizes.defaultSpace,
  });
  final Widget? child;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: top!,
        left: left!,
        right: right!,
        bottom: bottom!,
      ),
      child: child,
    );
  }
}
