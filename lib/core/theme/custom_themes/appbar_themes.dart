import 'package:ecom/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppbarThemes {
  AppbarThemes._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: Colors.transparent,
    iconTheme: IconThemeData(color: AppColors.dark, size: 18.0),
    actionsIconTheme: IconThemeData(color: AppColors.dark, size: 18.0),
    scrolledUnderElevation: 0.0,
  );

  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: Colors.transparent,
    iconTheme: IconThemeData(color: AppColors.white, size: 18.0),
    actionsIconTheme: IconThemeData(color: AppColors.white, size: 18.0),
    scrolledUnderElevation: 0.0,
  );
}
