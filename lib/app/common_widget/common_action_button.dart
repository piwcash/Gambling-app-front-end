import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class ActionButton extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const ActionButton({
    super.key,
    required this.title,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderColor),
      ),
      child: AppText(
        text: title,
        color: textColor,
        fontWeight: FontWeight.w700,
        textAlign: TextAlign.center,
        fontFamily: AppStrings.fontFamilyManrope,
        maxlines: 1,
      ),
    );
  }
}
