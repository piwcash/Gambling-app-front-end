import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';

class AppTheme {
  static const String _fontFamily = AppStrings.fontFamilyManrope;

  static const TextStyle _baseTextStyle = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.w300,
    fontFamily: AppStrings.fontFamilyManrope,
  );

  static final ThemeData _primaryTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: false,
    fontFamily: _fontFamily,

    scaffoldBackgroundColor: AppColors.black,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black,
      foregroundColor: AppColors.white,
      iconTheme: IconThemeData(color: AppColors.white),
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontFamily: AppStrings.fontFamilyManrope,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    ),

    textTheme: TextTheme(
      bodySmall: _baseTextStyle.copyWith(fontSize: 10.spMin),
      bodyMedium: _baseTextStyle.copyWith(fontSize: 12.spMin),
      bodyLarge: _baseTextStyle.copyWith(fontSize: 14.spMin),
      displayLarge: _baseTextStyle.copyWith(fontSize: 20.spMin),
      displayMedium: _baseTextStyle.copyWith(fontSize: 18.spMin),
      displaySmall: _baseTextStyle.copyWith(
        fontSize: 16.spMin,
        fontWeight: FontWeight.w400,
      ),
      headlineSmall: _baseTextStyle.copyWith(
        fontSize: 22.spMin,
        fontWeight: FontWeight.w500,
      ),
      headlineMedium: _baseTextStyle.copyWith(
        fontSize: 24.spMin,
        fontWeight: FontWeight.w500,
      ),
      headlineLarge: _baseTextStyle.copyWith(
        fontSize: 26.spMin,
        fontWeight: FontWeight.w500,
      ),
    ),

    // This is what controls the text highlight color while selecting text
    textSelectionTheme: const TextSelectionThemeData(
      // keep cursor black if you prefer:
      // cursorColor: AppColors.black,
      cursorColor: Colors.blue,

      // light blue selection (instead of black)
      selectionColor: Color(0xFF90CAF9),

      // handles color (Android)
      selectionHandleColor: Colors.blue,
    ),

    colorScheme: const ColorScheme.light(primary: AppColors.white),
  );

  const AppTheme._();

  static ThemeData get theme => _primaryTheme;
}
