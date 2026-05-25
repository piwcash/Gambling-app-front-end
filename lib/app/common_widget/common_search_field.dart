import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final double? height;
  final EdgeInsetsGeometry? contentPadding;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final bool readOnly;

  const CommonSearchField({
    super.key,
    this.controller,
    this.hintText = AppStrings.searchLeagueOrCompetition,
    this.height,
    this.contentPadding,
    this.onTap,
    this.onChanged,
    this.textInputAction,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 45.h,
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        textInputAction: textInputAction ?? TextInputAction.search,
        cursorColor: AppColors.white,
        style: TextStyle(
          color: AppColors.white,
          fontFamily: AppStrings.fontFamilyManrope,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.black0D1114,
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.grey929292,
            fontFamily: AppStrings.fontFamilyManrope,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 14.w, right: 8.w),
            child: AppAssets.iconsSearch.svg(),
          ),
          prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 12.h),
          contentPadding:
              contentPadding ??
              EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          enabledBorder: _border(),
          focusedBorder: _border(
            color: AppColors.white.withValues(alpha: 0.16),
          ),
          border: _border(),
        ),
      ),
    );
  }

  OutlineInputBorder _border({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(
        color: color ?? AppColors.white.withValues(alpha: 0.06),
      ),
    );
  }
}
