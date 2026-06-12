import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonDateSelector extends StatelessWidget {
  final List<CommonDateItem> dates;
  final ValueChanged<CommonDateItem>? onDateTap;

  const CommonDateSelector({super.key, required this.dates, this.onDateTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final date in dates) ...[
            SizedBox(
              width: 52.w,
              child: GestureDetector(
                onTap: () => onDateTap?.call(date),
                child: CommonDateTile(date: date),
              ),
            ),
            if (date != dates.last) SizedBox(width: 8.w),
          ],
        ],
      ),
    );
  }
}

class CommonDateItem {
  final String day;
  final String number;
  final DateTime date;
  final bool selected;

  const CommonDateItem({
    required this.day,
    required this.number,
    required this.date,
    this.selected = false,
  });

  CommonDateItem copyWith({
    String? day,
    String? number,
    DateTime? date,
    bool? selected,
  }) {
    return CommonDateItem(
      day: day ?? this.day,
      number: number ?? this.number,
      date: date ?? this.date,
      selected: selected ?? this.selected,
    );
  }
}

class CommonDateTile extends StatelessWidget {
  final CommonDateItem date;

  const CommonDateTile({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: date.selected
              ? const [AppColors.amaranth, Color(0xFF6A0809)]
              : const [AppColors.black1C2024, AppColors.black0D1114],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: date.selected ? AppColors.amaranth : AppColors.grey1C2024,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            text: date.day,
            color: date.selected ? AppColors.white : AppColors.grey929292,
            fontWeight: FontWeight.w500,
          ),

          SizedBox(height: 2.h),

          AppText(
            text: date.number,
            textSize: 20.spMin,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }
}
