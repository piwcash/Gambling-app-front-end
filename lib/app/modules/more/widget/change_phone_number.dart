import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';

class ChangePhoneNumber extends GetView<MoreController> {
  const ChangePhoneNumber({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      yHeight(15.h),
                      CommonHeader(title: AppStrings.changePhoneNumber),
                      yHeight(35.h),
                      AppText(
                        text: "Enter new phone number",
                        fontFamily: AppStrings.fontFamilyManrope,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey929292,
                      ),
                      yHeight(10.h),
                      CustomTextField(
                        controller: controller.changeCountry,
                        label: AppStrings.country,
                        hintText: AppStrings.selectCountry,
                        textInputAction: TextInputAction.next,
                        prefixIcon: AppAssets.iconsCountry.svg(),
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.changePhoneNumber,
                        label: AppStrings.phoneNumber,
                        hintText: AppStrings.enterPhoneNumber,
                        textInputAction: TextInputAction.next,
                        prefixIcon: AppAssets.iconsPhone.svg(),
                      ),
                      yHeight(24.h),
                    ],
                  ),
                ),
              ),
              CommonButton(title: AppStrings.sendCode),
              yHeight(24.h),
            ],
          ),
        ),
      ),
    );
  }
}

Widget profileImagePicker() {
  return AppAssets.iconsProfileUpload.svg(width: 105.w);
}
