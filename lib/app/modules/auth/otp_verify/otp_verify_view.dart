import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/storage/user_storage.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_otp_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import '../../../common_widget/inline_auth_text.dart';
import 'otp_verify_controller.dart';

class OtpVerifyView extends GetView<OtpVerifyController> {
  const OtpVerifyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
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
              AppAssets.iconsVerifyKey.svg(),
              yHeight(22.h),
              AppText(
                text: AppStrings.enterVerificationCode,
                fontFamily: AppStrings.fontFamilyManrope,
                textSize: 24.spMin,
                fontWeight: FontWeight.w700,
              ),
              yHeight(7.h),
              Text.rich(
                TextSpan(
                  text: AppStrings.verificationCodeSent,
                  style: TextStyle(
                    color: AppColors.grey929292,
                    fontFamily: AppStrings.fontFamilyManrope,
                    fontSize: 16.spMin,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: UserStorage.getUser()?.data?.phoneNumber ?? "",
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 16.spMin,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              yHeight(28.h),
              Obx(
                () => AppText(
                  text: controller.codeExpiryText,
                  fontFamily: AppStrings.fontFamilyManrope,
                  textSize: 18.spMin,
                  fontWeight: FontWeight.w500,
                ),
              ),
              yHeight(18.h),
              CommonOtpField(
                controller: controller.otpController,
                length: 4,
                onCompleted: (value) {},
              ),
              yHeight(2.h),
              CommonRichText(
                normalText: AppStrings.didNotReceiveCode,
                actionText: AppStrings.resend,
                onTap: () => controller.startCountdown(),
              ),
              yHeight(18.h),
              CommonButton(
                title: AppStrings.verifyAndContinue,
                onPressed: controller.submitOtp,
              ),
              yHeight(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
