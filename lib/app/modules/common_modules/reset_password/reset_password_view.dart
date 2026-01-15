import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/logo_title_subtitle_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BackButtonScaffold(
      child: SingleChildScrollView(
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
              ),
            ),
            10.verticalSpace,

            CustomButton(
              title: AppStrings.submit,
              textSize: 18.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              textFontWeight: FontWeight.w500,

              onTap: () {
                Get.offAllNamed(Routes.LOGIN);
              },
            ),
          ],
        ),
      ),
    );
  }
}
