import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class PasswrodChangeSuccessView extends StatelessWidget {
  const PasswrodChangeSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              yHeight(15.h),
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: GestureDetector(
                  onTap: Get.back,
                  child: AppAssets.iconsBackIcon.svg(),
                ),
              ),
              yHeight(105.h),
              AppAssets.imagesChangeSuccess.png(
                width: 105.w,
                height: 120.h,
                fit: BoxFit.contain,
              ),
              yHeight(20.h),
              AppText(
                text: AppStrings.passwordChangedSuccessfully,
                textSize: 27.spMin,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
                lineHeight: 1.2,
              ),
              yHeight(10.h),
              AppText(
                text: AppStrings.setNewPasswordDescription,
                color: AppColors.grey929292,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
                lineHeight: 1.4,
              ),
              yHeight(15.h),
              CommonButton(
                title: AppStrings.backToLogin,
                onPressed: () => Get.offAllNamed(Routes.AUTH_LOGIN),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
