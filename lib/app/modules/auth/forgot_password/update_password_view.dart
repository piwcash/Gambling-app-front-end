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

class UpdatePasswordView extends GetView<ForgotController> {
  const UpdatePasswordView({super.key});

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
                      yHeight(12.h),
                      AppAssets.imagesChangePass.png(
                        width: 120.w,
                        height: 120.h,
                        fit: BoxFit.contain,
                      ),
                      yHeight(15.h),
                      AppText(
                        text: AppStrings.passwordUpdate,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textSize: 27.spMin,
                        fontWeight: FontWeight.w700,
                      ),
                      yHeight(5.h),
                      AppText(
                        text: AppStrings.passwordChangeSuccess,
                        fontFamily: AppStrings.fontFamilyManrope,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                        lineHeight: 1.5,
                        color: AppColors.grey929292,
                      ),
                      yHeight(18.h),
                      Form(
                        key: controller.updatePasswordFormKey,
                        child: Column(
                          children: [
                            Obx(
                              () => CustomTextField(
                                controller: controller.passwordController,
                                label: AppStrings.password,
                                hintText: AppStrings.enterPassword,
                                obscureText: controller.obscurePassword.value,
                                textInputAction: TextInputAction.next,
                                prefixIcon: AppAssets.iconsKey.svg(),
                                validator: Validators.validatePassword,
                                suffixIcon: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  splashRadius: 18.r,
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                  icon: Icon(
                                    controller.obscurePassword.value
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: AppColors.grey929292,
                                    size: 18.spMin,
                                  ),
                                ),
                              ),
                            ),
                            yHeight(16.h),
                            Obx(
                              () => CustomTextField(
                                controller:
                                    controller.confirmPasswordController,
                                label: AppStrings.confirmPassword,
                                hintText: AppStrings.confirmPasswordHint,
                                obscureText:
                                    controller.obscureConfirmPassword.value,
                                textInputAction: TextInputAction.done,
                                prefixIcon: AppAssets.iconsKey.svg(),
                                validator: (value) =>
                                    Validators.validateConfirmPassword(
                                      value,
                                      controller.passwordController.text,
                                    ),
                                suffixIcon: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  splashRadius: 18.r,
                                  onPressed: controller
                                      .toggleConfirmPasswordVisibility,
                                  icon: Icon(
                                    controller.obscureConfirmPassword.value
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: AppColors.grey929292,
                                    size: 18.spMin,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      yHeight(24.h),
                    ],
                  ),
                ),
              ),
              CommonButton(
                title: AppStrings.continues,
                onPressed: controller.submitUpdatePassword,
              ),
              yHeight(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
