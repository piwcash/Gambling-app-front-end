import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_controller.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_strings.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../../../widgets/title_textfield_widget.dart';

class ProChangePassowordView extends StatelessWidget {
  const ProChangePassowordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: ""),
      body: GetBuilder<ProSettingController>(
        builder: (controller) => SingleChildScrollView(
          child: Form(
            key: controller.changePasswordKey,
            child: Column(
              children: [
                Align(
                  alignment: AlignmentGeometry.center,
                  child: AppAssets.iconsChangePassword.svg(),
                ),
                yHeight(15.spMin),
                // Old password
                CustomTitleTextfieldWidget(
                  isVisible: controller.oldPasswordVisible.value,
                  controller: controller.oldPasswordCtr,
                  title: AppStrings.oldPassword,
                  hintText: AppStrings.enterOldPassword,
                  suffixIcon: controller.oldPasswordVisible.value
                      ? AppAssets.iconsEyeVisible.svg()
                      : AppAssets.iconsEyeHide.svg(),
                  onTapSuffixIcon: () => controller.oldPasswordVisibility(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Old Password is required';
                    }
                    if (value.length < 8) {
                      return 'Old Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),

                // New password
                CustomTitleTextfieldWidget(
                  isVisible: controller.newPasswordVisible.value,
                  controller: controller.newPasswordCtr,
                  title: AppStrings.newPassword,
                  hintText: AppStrings.enterConfirmPassword,
                  suffixIcon: controller.newPasswordVisible.value
                      ? AppAssets.iconsEyeVisible.svg()
                      : AppAssets.iconsEyeHide.svg(),
                  onTapSuffixIcon: () => controller.newPasswordVisibility(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'New Password is required';
                    }
                    if (!passwordRegex.hasMatch(value)) {
                      return 'Password must be at least 8 characters and include uppercase, Lowercase, Number, and Special character.';
                    }
                    return null;
                  },
                ),
                // Confirmed password
                CustomTitleTextfieldWidget(
                  isVisible: controller.confirmPasswordVisible.value,
                  controller: controller.confirmPasswordCtr,
                  title: AppStrings.confirmPassword,
                  hintText: AppStrings.confirmPasswords,
                  suffixIcon: controller.confirmPasswordVisible.value
                      ? AppAssets.iconsEyeVisible.svg()
                      : AppAssets.iconsEyeHide.svg(),
                  onTapSuffixIcon: () => controller.confirmPasswordVisibility(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != controller.newPasswordCtr.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                yHeight(5.spMin),
                // Change
                CustomButton(
                  title: AppStrings.change,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textSize: 18.spMin,
                  textFontWeight: FontWeight.w500,
                  onTap: () {
                    if (controller.changePasswordValidation()) {
                      controller.changePasswordCall();
                    }
                  },
                ),
              ],
            ).paddingSymmetric(horizontal: 18),
          ),
        ),
      ),
    );
  }
}
