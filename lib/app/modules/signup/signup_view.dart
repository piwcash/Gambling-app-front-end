import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/term_section_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'signup_controller.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = true;

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(SignupController());
    return BackButtonScaffold(
      // backgroundColor: AppColors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                AppAssets.logoHippo.png(height: context.width * .2),
                20.verticalSpace,

                /// TITLE
                AuthTitleWidget2(
                  title: AppStrings.letGetStarted,
                  subtitle: AppStrings.enterDetailsToRegister,
                ),
                10.verticalSpace,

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
                15.verticalSpace,
                TermsSection(),
                15.verticalSpace,

                /// SIGN IN BUTTON
                CustomButton(
                  title: AppStrings.singUp,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textSize: 18.spMin,
                  textFontWeight: FontWeight.w500,
                  onTap: () {
                    if (controller.validateSignup()) {
                      controller.signupUser();
                    }
                  },
                ),

                /// SOCIAL
                40.verticalSpace,

                /// SIGN UP
                Row(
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
                10.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }

  //OR LOGIN WITH WIDGET
  Widget orLoginWithWidget() {
    return Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: AppColors.greyE5E7EB)),
        20.horizontalSpace,
        AppText(
          text: AppStrings.orLoginWith,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          color: AppColors.grey6A7282,
          fontFamily: AppStrings.fontFamilyUrbanist,
        ),
        20.horizontalSpace,

        Expanded(child: Divider(thickness: 1, color: AppColors.greyE5E7EB)),
      ],
    );
  }
}
