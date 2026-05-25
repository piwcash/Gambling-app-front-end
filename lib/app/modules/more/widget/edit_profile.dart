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

class EditProfile extends GetView<MoreController> {
  const EditProfile({super.key});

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
                      CommonHeader(title: "Edit profile"),
                      yHeight(30.h),
                      Center(child: profileImagePicker()),
                      yHeight(35.h),
                      CustomTextField(
                        controller: controller.editProfileName,
                        label: AppStrings.fullName,
                        hintText: AppStrings.enterFullName,
                        textInputAction: TextInputAction.next,
                        prefixIcon: AppAssets.iconsFullName.svg(),
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.editProfileCountry,
                        label: AppStrings.country,
                        hintText: AppStrings.selectCountry,
                        textInputAction: TextInputAction.next,
                        prefixIcon: AppAssets.iconsCountry.svg(),
                      ),
                      yHeight(24.h),
                    ],
                  ),
                ),
              ),
              CommonButton(title: "Save Changes", onPressed: () => Get.back()),
              yHeight(24.h),
            ],
          ),
        ),
      ),
    );
  }
}

Widget profileImagePicker() {
  return Column(
    children: [
      AppAssets.iconsProfileUpload.svg(width: 105.w),
      yHeight(10.h),
      AppText(
        text: "Tab to change photo",
        color: AppColors.grey929292,
        fontWeight: FontWeight.w500,
        fontFamily: AppStrings.fontFamilyManrope,
      ),
    ],
  );
}
