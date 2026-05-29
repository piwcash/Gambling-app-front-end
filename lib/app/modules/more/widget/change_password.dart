import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common/util/validators.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import '../screen/more_controller.dart';

class ChangePassword extends GetView<MoreController> {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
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
                      yHeight(10.h),
                      AppAssets.imagesChangePass.png(
                        width: 120.w,
                        height: 120.h,
                        fit: BoxFit.contain,
                      ),
                      yHeight(10.h),
                      AppText(
                        text: AppStrings.changePassword,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textSize: 24.spMin,
                        fontWeight: FontWeight.w700,
                      ),
                      yHeight(5.h),
                      AppText(
                        text: AppStrings.yourNewPassword,
                        fontFamily: AppStrings.fontFamilyManrope,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                        lineHeight: 1.5,
                        color: AppColors.grey929292,
                      ),
                      yHeight(18.h),
                      Form(
                        key: controller.changePasswordFormKey,
                        child: Column(
                          children: [
                            Obx(
                              () => CustomTextField(
                                controller: controller.oldPassword,
                                label: AppStrings.oldPassword,
                                hintText: "Enter old password",
                                obscureText:
                                    controller.obscureOldPassword.value,
                                textInputAction: TextInputAction.next,
                                prefixIcon: AppAssets.iconsKey.svg(),
                                validator: Validators.validatePassword,
                                suffixIcon: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  splashRadius: 18.r,
                                  onPressed:
                                      controller.toggleOldPasswordVisibility,
                                  icon: Icon(
                                    controller.obscureOldPassword.value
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
                                controller: controller.newPassword,
                                label: AppStrings.newPassword,
                                hintText: "Enter new password",
                                obscureText:
                                    controller.obscureNewPassword.value,
                                textInputAction: TextInputAction.next,
                                prefixIcon: AppAssets.iconsKey.svg(),
                                validator: Validators.validatePassword,
                                suffixIcon: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  splashRadius: 18.r,
                                  onPressed:
                                      controller.toggleNewPasswordVisibility,
                                  icon: Icon(
                                    controller.obscureNewPassword.value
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
                                hintText: "Confirm password",
                                obscureText:
                                    controller.obscureConfirmPassword.value,
                                textInputAction: TextInputAction.done,
                                prefixIcon: AppAssets.iconsKey.svg(),
                                validator: (value) =>
                                    Validators.validateConfirmPassword(
                                      value,
                                      controller.newPassword.text,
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
                      yHeight(28.h),
                    ],
                  ),
                ),
              ),
              CommonButton(
                title: AppStrings.updatePassword,
                onPressed: controller.changePassword,
              ),
              yHeight(15.h),
            ],
          ),
        ),
      ),
    );
  }
}
