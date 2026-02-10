import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/common_modules/login/login_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/remember_me_widget.dart';
import 'package:capturepro/app/modules/widgets/social_login_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(LoginController());
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  10.verticalSpace,
                  AppAssets.logoHippo.png(height: context.width * .2),
                  20.verticalSpace,

                  /// TITLE
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: AuthTitleWidget(
                      title: "Welcome to Capture Pro",
                      subtitle: AppStrings.heyEnterYourDetails,
                    ),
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

                  5.verticalSpace,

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
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                  ),

                  /// REMEMBER + FORGOT
                  Obx(
                    () => RememberMeWidget(
                      value: controller.rememberMe.value,
                      onChanged: (val) {
                        controller.updateRememberMe(val ?? false);
                      },
                      onForgot: () {
                        Get.toNamed(Routes.FORGOT_PASSWORD);
                        // navigate to forgot password
                      },
                    ),
                  ),

                  15.verticalSpace,

                  /// SIGN IN BUTTON
                  CustomButton(
                    title: AppStrings.signin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    textSize: 18.spMin,
                    textFontWeight: FontWeight.w500,
                    onTap: () {
                      if (controller.validateForm()) {
                        controller.loginCall();
                      }
                    },
                  ),

                  35.verticalSpace,

                  /// OR
                  orLoginWithWidget(),

                  20.verticalSpace,

                  /// SOCIAL
                  const SocialLoginWidget(),

                  40.verticalSpace,

                  /// SIGN UP
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: AppStrings.dontHaveAccount,
                        textSize: 16.spMin,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blue1E2939,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                      ),
                      InkWell(
                        onTap: () {
                          var role = Storage.getValue(Constants.role);

                          printLog("role: $role");
                          Storage.getValue(Constants.role) == Roles.pro.name
                              ? Get.toNamed(Routes.PRO_SIGNUP)
                              : Get.toNamed(Routes.SIGNUP);
                        },
                        child: AppText(
                          text: AppStrings.createNow,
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
                ],
              ),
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
