import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class StatusBadge extends StatelessWidget {
  final String text;
  final Color color;
  final double height;
  final double width;

  const StatusBadge({
    super.key,
    required this.text,
    this.color = AppColors.blueBEDBFF,
    this.height = 18,
    this.width = 82,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: AppText(
          text: text,
          fontFamily: AppStrings.fontFamilyManrope,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
          textSize: 12,
          letterSpacing: .3,
        ),
      ),
    );
  }
}
