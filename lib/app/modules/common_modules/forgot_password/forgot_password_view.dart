import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/logo_title_subtitle_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BackButtonScaffold(
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            LogoTitleSubtitleWidget(
              icon: AppAssets.iconsMessage,
              subtitle: AppStrings.enterRegisterEmail,
              title: AppStrings.forgotPswd2,
            ),
            15.verticalSpace,
            CustomTitleTextfieldWidget(
              controller: controller.emailTextEditingController,
              title: AppStrings.emailAddress,
              hintText: AppStrings.exampleCom,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email is required';
                }
                if (!GetUtils.isEmail(value)) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            10.verticalSpace,
            CustomButton(
              title: AppStrings.submit,
              textSize: 18.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              textFontWeight: FontWeight.w500,
              onTap: () {
                if (controller.forgetPasswordValidation()) {
                  controller.forgetPasswordCall();
                }
                // Get.toNamed(Routes.OTP_VERIFICATION);
              },
            ),
          ],
        ),
      ),
    );
  }
}
