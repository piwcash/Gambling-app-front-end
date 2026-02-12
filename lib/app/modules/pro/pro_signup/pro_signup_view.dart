import 'package:capturepro/app/modules/pro/pro_signup/pro_signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';

class ProSignupView extends StatefulWidget {
  const ProSignupView({super.key});

  @override
  State<ProSignupView> createState() => _ProSignupViewState();
}

class _ProSignupViewState extends State<ProSignupView> {
  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProSignupController());
    return BackButtonScaffold(
      // backgroundColor: AppColors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                10.verticalSpace,

                AppAssets.logoHippo.png(height: context.width * .2),

                10.verticalSpace,

                /// TITLE
                AuthTitleWidget2(
                  title: AppStrings.letGetStarted,
                  subtitle: AppStrings.enterDetailsToRegister,
                ),

                20.verticalSpace,

                /// EMAIL
                CustomTitleTextfieldWidget(
                  controller: controller.emailTextController,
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

                /// PASSWORD
                Obx(
                  () => CustomTitleTextfieldWidget(
                    controller: controller.pswdTextController,
                    title: AppStrings.password,
                    isVisible: controller.isPswdVisible.value,
                    suffixIcon: controller.isPswdVisible.value
                        ? AppAssets.iconsEyeVisible.svg()
                        : AppAssets.iconsEyeHide.svg(),
                    hintText: AppStrings.enterPswd,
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

                ///CONFIRM PASSWORD
                Obx(
                  () => CustomTitleTextfieldWidget(
                    controller: controller.confirmPswdTextController,
                    title: AppStrings.confirmPassword.sentenceCase(),
                    isVisible: controller.isConfirmPswdVisible.value,
                    suffixIcon: controller.isConfirmPswdVisible.value
                        ? AppAssets.iconsEyeVisible.svg()
                        : AppAssets.iconsEyeHide.svg(),
                    hintText: AppStrings.confirmPassword.sentenceCase(),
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

                /// SIGN IN BUTTON
                CustomButton(
                  title: AppStrings.singUp,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textSize: 18.spMin,
                  textFontWeight: FontWeight.w500,
                  onTap: () {
                    if (controller.validateForm()) {
                      controller.signupProvider();
                      // Get.toNamed(Routes.PRO_COMPLETE_PROFILE);
                    }
                  },
                ),

                /// SOCIAL
                SizedBox(height: Get.height * .1),

                /// SIGN UP
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: AppStrings.alreadyHaveAccount,
                        textSize: 16.spMin,
                        lineHeight: 1.5,

                        fontWeight: FontWeight.w400,
                        color: AppColors.blue1E2939,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: AppText(
                          text: AppStrings.login,
                          lineHeight: 1.5,
                          textSize: 16.spMin,
                          fontWeight: FontWeight.w400,
                          color: AppColors.yellowA65F00,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          underline: true,
                          underlineColor: AppColors.yellowA65F00,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
