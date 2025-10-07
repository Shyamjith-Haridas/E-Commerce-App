import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/core/constants/app_texts.dart';
import 'package:flutter/material.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Divider(
            color: isDark ? AppColors.white : AppColors.grey,
            indent: 60.0,
            endIndent: 5.0,
          ),
        ),
        Text(AppTexts.tOR, style: Theme.of(context).textTheme.bodyMedium),
        Flexible(
          child: Divider(
            color: isDark ? AppColors.white : AppColors.grey,
            indent: 5.0,
            endIndent: 60.0,
          ),
        ),
      ],
    );
  }
}
