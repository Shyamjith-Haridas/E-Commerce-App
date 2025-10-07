import 'package:ecom/core/theme/custom_themes/appbar_themes.dart';
import 'package:ecom/core/theme/custom_themes/elevated_button_theme.dart';
import 'package:ecom/core/theme/custom_themes/outline_button_theme.dart';
import 'package:ecom/core/theme/custom_themes/text_themes.dart';
import 'package:ecom/core/theme/custom_themes/textfield_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lighTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    textTheme: TextThemes.lightTextTheme,
    appBarTheme: AppbarThemes.lightAppBarTheme,
    elevatedButtonTheme: ElevatedButtonThemes.lightElevatedButtonTheme,
    outlinedButtonTheme: OutlinedButtonThemes.lightOutlinedButtonTheme,
    inputDecorationTheme: TextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    textTheme: TextThemes.darkTextTheme,
    appBarTheme: AppbarThemes.darkAppBarTheme,
    elevatedButtonTheme: ElevatedButtonThemes.darkElevatedButtonTheme,
    outlinedButtonTheme: OutlinedButtonThemes.darkOutlinedButtonTheme,
    inputDecorationTheme: TextFormFieldTheme.darkInputDecorationTheme,
  );
}
