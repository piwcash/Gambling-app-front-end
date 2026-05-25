import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonSettingsRow extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final String? prefixIcon;

  const CommonSettingsRow({
    super.key,
    required this.title,
    this.onTap,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 45.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          color: title == AppStrings.logOut
              ? AppColors.amaranth.withValues(alpha: .1)
              : AppColors.black0D1114,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: title == AppStrings.logOut
                ? AppColors.amaranth.withValues(alpha: 0.4)
                : AppColors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            prefixIcon!.svg(color: AppColors.grey929292, width: 16.w),
            xWidth(10.w),
            Expanded(
              child: AppText(
                text: title,
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w500,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
            ),
            AppAssets.iconsChevronDown.svg(),
          ],
        ),
      ),
    );
  }
}
