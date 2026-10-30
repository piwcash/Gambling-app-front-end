// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? labelTrailing;
  final Widget? inputLeading;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool? readOnly;
  final bool showLabel;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    required this.hintText,
    this.prefixIcon,
    this.readOnly,
    this.labelTrailing,
    this.inputLeading,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.autofillHints,
    this.onChanged,
    this.validator,
    this.showLabel = true,
    this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ?? EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLabel)
            Row(
              children: [
                if (prefixIcon != null) ...[prefixIcon!, SizedBox(width: 8.w)],
                AppText(
                  text: label,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w600,
                ),
                if (labelTrailing != null) ...[const Spacer(), labelTrailing!],
              ],
            ),
          if (showLabel) yHeight(10.h),
          TextFormField(
            readOnly: readOnly ?? false,
            onTap: onTap,
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            inputFormatters: inputFormatters,
            autofillHints: autofillHints,
            onChanged: onChanged,
            validator: validator,
            cursorColor: AppColors.white,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyManrope,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              hintText: hintText,
              prefixIcon: inputLeading == null
                  ? null
                  : Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: inputLeading,
                    ),
              prefixIconConstraints: inputLeading == null
                  ? null
                  : const BoxConstraints(minWidth: 0, minHeight: 0),
              hintStyle: TextStyle(
                color: AppColors.grey929292,
                fontSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w500,
              ),
              errorStyle: TextStyle(
                height: 0.4,
                color: AppColors.amaranth,
                fontSize: 13.spMin,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w400,
              ),
              suffixIcon: suffixIcon,
              suffixIconConstraints: BoxConstraints(
                minWidth: 24.w,
                minHeight: 24.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
