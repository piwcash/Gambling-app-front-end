import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

Widget buildTabItem({
  required int index,
  required int selectedIndex,
  required String title,
  required Function(int) onChanged,
}) {
  final isSelected = selectedIndex == index;

  return Expanded(
    child: InkWell(
      onTap: () => onChanged(index),
      borderRadius: BorderRadius.circular(8.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.amaranth : AppColors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.amaranth
                : AppColors.white.withValues(alpha: 0.14),
          ),
        ),
        child: AppText(
          text: title,
          color: isSelected ? AppColors.white : AppColors.grey929292,
          fontWeight: FontWeight.w700,
          textAlign: TextAlign.center,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
        ),
      ),
    ),
  );
}
