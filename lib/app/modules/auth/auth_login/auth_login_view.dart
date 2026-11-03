import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_checkbox.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/common_widget/inline_auth_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import '../auth_signup/auth_signup_controller.dart';
import 'auth_login_controller.dart';

class AuthLoginView extends GetView<AuthLoginController> {
  const AuthLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: AutofillGroup(
                  child: Form(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        yHeight(15.h),
                        logo(),
                        yHeight(10.h),
                        AppText(
                          text: AppStrings.welcomeBack,
                          fontFamily: AppStrings.fontFamilyManrope,
                          textSize: 27.spMin,
                          fontWeight: FontWeight.w700,
                        ),
                        yHeight(5.h),
                        AppText(
                          text: AppStrings.signInContinueVoting,
                          fontFamily: AppStrings.fontFamilyManrope,
                          color: AppColors.grey929292,
                          textSize: 15.spMin,
                          fontWeight: FontWeight.w400,
                          lineHeight: 1.5,
                        ),
                        // Phone number field
                        yHeight(18.h),
                        CustomTextField(
                          controller: controller.phoneController,
                          label: AppStrings.phoneNumber,
                          hintText: AppStrings.enterPhoneNumber,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.telephoneNumber],
                          prefixIcon: AppAssets.iconsPhone.svg(),
                          inputLeading: Obx(
                            () => DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: controller.countryCode.value,
                                isDense: true,
                                menuMaxHeight: 300.h,
                                dropdownColor: AppColors.black0D1114,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16.spMin,
                                  fontFamily: AppStrings.fontFamilyManrope,
                                ),
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColors.grey929292,
                                  size: 20.spMin,
                                ),
                                selectedItemBuilder: (context) =>
                                    AuthSignupController.countryCodes
                                        .map((code) => Text(code))
                                        .toList(),
                                items: AuthSignupController.countryCodes
                                    .map(
                                      (code) => DropdownMenuItem(
                                        value: code,
                                        child: Text(code),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.countryCode.value = value;
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        // Password  field
                        yHeight(16.h),
                        Obx(
                          () => CustomTextField(
                            controller: controller.passwordController,
                            label: AppStrings.password,
                            hintText: AppStrings.enterPassword,
                            obscureText: controller.obscurePassword.value,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.password],
                            prefixIcon: AppAssets.iconsKey.svg(),
                            suffixIcon: IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              splashRadius: 18.r,
                              onPressed: controller.togglePasswordVisibility,
                              icon: Icon(
                                controller.obscurePassword.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: AppColors.grey929292,
                              ),
                            ),
                          ),
                        ),
                        //  Remember Me
                        yHeight(12.h),
                        Row(
                          children: [
                            Obx(
                              () => CommonCheckbox(
                                value: controller.rememberMe.value,
                                onChanged: controller.toggleRememberMe,
                              ),
                            ),
                            xWidth(5.w),
                            AppText(
                              text: AppStrings.rememberMe,
                              fontFamily: AppStrings.fontFamilyManrope,
                              fontWeight: FontWeight.w600,
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () => Get.toNamed(Routes.FORGOT),
                              style: TextButton.styleFrom(
                                minimumSize: Size.zero,
                                padding: EdgeInsets.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: AppText(
                                text: AppStrings.forgotPassword,
                                fontFamily: AppStrings.fontFamilyManrope,
                                fontWeight: FontWeight.w600,
                                color: AppColors.redFF2C32,
                                underline: true,
                                underlineColor: AppColors.redFF2C32,
                              ),
                            ),
                          ],
                        ),
                        yHeight(18.h),
                        CommonButton(
                          title: AppStrings.signIn,
                          onPressed: controller.submitLogin,
                        ),
                        yHeight(18.h),
                        socialLoginIcon(controller: controller),
                        yHeight(30.h),
                        Center(
                          child: CommonRichText(
                            normalText: AppStrings.dontHaveAnAccount,
                            actionText: AppStrings.signUp,
                            onTap: () => Get.toNamed(Routes.AUTH_SIGNUP),
                          ),
                        ),
                        yHeight(22.h),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget logo() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [AppAssets.imagesAppLogo.png(width: 80.w, fit: BoxFit.contain)],
  );
}

Widget socialLoginIcon({required AuthLoginController controller}) {
  final socialIcons = [
    // (icon: AppAssets.iconsFacebookLogo, provider: SocialLoginProvider.facebook),
    (icon: AppAssets.iconsGoogleLogo, provider: SocialLoginProvider.google),
    (icon: AppAssets.iconsAppleLogo, provider: SocialLoginProvider.apple),
    // (icon: AppAssets.iconsXLogo, provider: SocialLoginProvider.x),
  ];
  return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.topCenter,
    children: [
      Container(
        margin: EdgeInsets.only(top: 5.h),
        padding: EdgeInsets.only(top: 17.h, bottom: 17.h),
        decoration: BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            color: Color(0xFFFF5A1F).withValues(alpha: .8),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: socialIcons.map((socialIcon) {
            return GestureDetector(
              onTap: () =>
                  controller.signInWithSocialProvider(socialIcon.provider),
              child: Center(
                child: socialIcon.icon.svg().paddingSymmetric(horizontal: 9.w),
              ),
            );
          }).toList(),
        ),
      ),
      Positioned(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          color: AppColors.grey0F0A0A,
          child: AppText(
            text: AppStrings.orContinueWith,
            fontFamily: AppStrings.fontFamilyManrope,
            color: AppColors.greC9C9C9,
            textSize: 12.spMin,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}
