import 'package:ecom/core/di/locator.dart';
import 'package:ecom/core/theme/app_theme.dart';
import 'package:ecom/features/onboard/presentation/pages/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(402, 874),
      minTextAdapt: true,
      child: MaterialApp(
        themeMode: ThemeMode.system,
        theme: AppTheme.lighTheme,
        darkTheme: AppTheme.darkTheme,
        home: OnboardingScreen(),
      ),
    );
  }
}
