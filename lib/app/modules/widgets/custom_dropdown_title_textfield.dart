import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class CustomDropdownTitleTextfield<T> extends StatelessWidget {
  final String title;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final double? borderRadius;
  final bool? hideTitle;
  final int? maxLength;
  final String? Function(String?)? validator;

  final TextEditingController controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? readOnly;
  final bool? isVisible;

  final void Function()? onTapSuffixIcon;
  final void Function()? onTapOnTextfield;

  // 👇 Dropdown properties with generic type
  final bool isDropdown;
  final List<DropdownMenuItem<T>>? dropdownItems;
  final T? dropdownValue;
  final void Function(T?)? onDropdownChanged;

  const CustomDropdownTitleTextfield({
    super.key,
    required this.controller,
    required this.title,
    this.suffixIcon,
    this.hideTitle,
    this.onTapSuffixIcon,
    this.prefixIcon,
    this.maxLength,
    this.hintText,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.borderRadius,
    this.isVisible,
    this.validator,
    this.onTapOnTextfield,
    this.isDropdown = false,
    this.dropdownItems,
    this.dropdownValue,
    this.onDropdownChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: (hideTitle == true) ? 0 : context.height * .01,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hideTitle == true)
            ...{}
          else ...{
            AppText(
              text: title,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              color: AppColors.blue101828,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            SizedBox(height: 8.h),
          },

          // 👇 Dropdown with EXACT design specs
          if (isDropdown && dropdownItems != null)
            Container(
              height: 40.h, // 👈 Exact height from design
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.greyD1D5DC),
                borderRadius: BorderRadius.circular(
                  12.r,
                ), // 👈 border-radius: 12px
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  isExpanded: true,
                  hint: Text(
                    hintText ?? '',
                    style: TextStyle(
                      color: AppColors.grey6A7282,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  value: dropdownValue,
                  icon:
                      suffixIcon ??
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.blue101828,
                        size: 12.sp,
                      ),
                  items: dropdownItems,
                  onChanged: onDropdownChanged,
                  style: TextStyle(
                    color: AppColors.grey6A7282,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                  ),
                  dropdownColor: AppColors.white,
                  isDense: true,
                ),
              ),
            )
          else
            CustomTextFieldWidget(
              onTap: onTapOnTextfield,
              readOnly: readOnly,
              controller: controller,
              maxLines: maxLines,
              isObscure: isVisible,
              suffixIcon: suffixIcon,
              maxLength: maxLength,
              prefixIcon: prefixIcon,
              minLines: minLines,
              validator: validator,
              hintText: hintText,
              onTapOnSuffixIcon: onTapSuffixIcon,
            ),
        ],
      ),
    );
  }
}
