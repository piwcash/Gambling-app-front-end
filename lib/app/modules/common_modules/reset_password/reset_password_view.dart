import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/logo_title_subtitle_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BackButtonScaffold(
      child: SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              LogoTitleSubtitleWidget(
                icon: AppAssets.iconsLock,
                subtitle: AppStrings.yourNewPswdMustBe,
                title: AppStrings.createNewPswd,
              ),
              10.verticalSpace,

              //PASSWORD
              Obx(
                () => CustomTitleTextfieldWidget(
                  controller: controller.pswdTextController,
                  title: AppStrings.password,
                  hintText: AppStrings.enterPassword,
                  isVisible: controller.isPswdVisible.value,
                  suffixIcon: controller.isPswdVisible.value
                      ? AppAssets.iconsEyeVisible.svg()
                      : AppAssets.iconsEyeHide.svg(),
                  onTapSuffixIcon: () {
                    controller.updatePasswordVisibility();
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (!passwordRegex.hasMatch(value)) {
                      return 'Password must be at least 8 characters and include uppercase, Lowercase, Number, and Special character.';
                    }

                    return null;
                  },
                ),
              ),
              10.verticalSpace,

              //CONFIRM PASSWORD
              Obx(
                () => CustomTitleTextfieldWidget(
                  controller: controller.confirmPswdTextController,
                  title: AppStrings.confirmPassword,
                  hintText: AppStrings.confirmPassword,
                  isVisible: controller.isConfirmPswdVisible.value,
                  suffixIcon: controller.isConfirmPswdVisible.value
                      ? AppAssets.iconsEyeVisible.svg()
                      : AppAssets.iconsEyeHide.svg(),

                  onTapSuffixIcon: () {
                    controller.updateConfirmPasswordVisibility();
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != controller.pswdTextController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
              ),
              10.verticalSpace,

              CustomButton(
                title: AppStrings.submit,
                textSize: 18.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textFontWeight: FontWeight.w500,
                onTap: () {
                  if (controller.resetPassowrddValid()) {
                    controller.resetPasswordCall();
                  }
                  // Get.offAllNamed(Routes.LOGIN);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
