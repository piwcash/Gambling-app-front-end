import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/validators.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'forgot_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class ForgotPasswordView extends GetView<ForgotController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                yHeight(15.h),
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: GestureDetector(
                    onTap: Get.back,
                    child: AppAssets.iconsBackIcon.svg(),
                  ),
                ),
                AppAssets.imagesVerifyEmail.png(
                  width: 100.w,
                  height: 100.h,
                  fit: BoxFit.contain,
                ),
                yHeight(15.h),
                AppText(
                  text: AppStrings.forgotPass,
                  fontFamily: AppStrings.fontFamilyManrope,
                  textSize: 27.spMin,
                  fontWeight: FontWeight.w700,
                ),
                yHeight(5.h),
                AppText(
                  text: AppStrings.phoneDescription,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                  lineHeight: 1.5,
                  color: AppColors.grey929292,
                ),
                yHeight(18.h),
                CustomTextField(
                  controller: controller.phoneNumberController,
                  label: AppStrings.phoneNumber,
                  hintText: AppStrings.enterPhoneNumber,
                  textInputAction: TextInputAction.next,
                  prefixIcon: AppAssets.iconsPhone.svg(),
                  validator: Validators.validatePhone,
                ),
                yHeight(28.h),
                CommonButton(
                  title: AppStrings.submit,
                  onPressed: controller.submitForgotPassword,
                ),
                yHeight(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
