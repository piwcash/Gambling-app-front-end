import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class CommonCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final double size;
  final double checkSize;
  final double padding;
  final double borderRadius;
  final double borderWidth;
  final Color selectedColor;
  final Color unselectedColor;
  final Color checkColor;

  const CommonCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 18,
    this.checkSize = 12,
    this.padding = 1,
    this.borderRadius = 5,
    this.borderWidth = 1.1,
    this.selectedColor = AppColors.amaranth,
    this.unselectedColor = AppColors.grey929292,
    this.checkColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: size.w,
        height: size.w,
        padding: EdgeInsets.all(padding.w),
        decoration: BoxDecoration(
          color: value ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: Border.all(
            color: value ? selectedColor : unselectedColor,
            width: borderWidth.w,
          ),
        ),
        child: value
            ? Icon(Icons.check, color: checkColor, size: checkSize.spMin)
            : null,
      ),
    );
  }
}
