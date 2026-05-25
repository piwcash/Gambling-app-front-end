import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final double? height;
  final double? width;
  final Color backgroundColor;
  final Color foregroundColor;
  final double borderRadius;
  final double? textSize;
  final Color? borderColor;

  const CommonButton({
    super.key,
    required this.title,
    this.onPressed,
    this.height,
    this.width,
    this.backgroundColor = AppColors.amaranth,
    this.foregroundColor = AppColors.white,
    this.borderRadius = 12,
    this.textSize,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: backgroundColor,
          disabledForegroundColor: foregroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
          textStyle: TextStyle(
            fontFamily: AppStrings.fontFamilyManrope,
            fontSize: 14.spMin,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: AppText(
          textSize: textSize,
          text: title,
          color: AppColors.white,
          fontFamily: AppStrings.fontFamilyManrope,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
