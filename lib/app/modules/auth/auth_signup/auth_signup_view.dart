import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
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
import 'auth_signup_controller.dart';

class AuthSignupView extends GetView<AuthSignupController> {
  const AuthSignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      yHeight(15.h),
                      AppAssets.imagesAppLogo.png(width: 80.w),
                      yHeight(15.h),
                      AppText(
                        text: AppStrings.createAccount,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textSize: 27.spMin,
                        fontWeight: FontWeight.w700,
                      ),
                      yHeight(5.h),
                      AppText(
                        text: AppStrings.joinGlobalVotingCommunity,
                        fontFamily: AppStrings.fontFamilyManrope,
                        color: AppColors.grey929292,
                        textSize: 15.spMin,
                        fontWeight: FontWeight.w400,
                      ),
                      yHeight(18.h),
                      CustomTextField(
                        controller: controller.phoneController,
                        label: AppStrings.phoneNumber,
                        hintText: AppStrings.enterPhoneNumber,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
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
                      yHeight(15.h),
                      Obx(
                        () => CustomTextField(
                          controller: controller.passwordController,
                          label: AppStrings.password,
                          hintText: AppStrings.enterPassword,
                          obscureText: controller.obscurePassword.value,
                          textInputAction: TextInputAction.next,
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
                              size: 18.spMin,
                            ),
                          ),
                        ),
                      ),
                      yHeight(15.h),
                      Obx(
                        () => CustomTextField(
                          controller: controller.confirmPasswordController,
                          label: AppStrings.confirmPassword,
                          hintText: AppStrings.confirmPasswordHint,
                          obscureText: controller.obscureConfirmPassword.value,
                          textInputAction: TextInputAction.done,
                          prefixIcon: AppAssets.iconsKey.svg(),
                          suffixIcon: IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            splashRadius: 18.r,
                            onPressed:
                                controller.toggleConfirmPasswordVisibility,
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
                      yHeight(18.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => CommonCheckbox(
                              value: controller.acceptTerms.value,
                              onChanged: controller.toggleAcceptTerms,
                            ),
                          ),
                          xWidth(8.w),
                          Expanded(child: termsAndPrivacyText()),
                        ],
                      ),
                      yHeight(10.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => CommonCheckbox(
                              value: controller.allowTwilioOtp.value,
                              onChanged: (value) =>
                                  controller.allowTwilioOtp.value = value,
                            ),
                          ),
                          xWidth(8.w),
                          Expanded(
                            child: AppText(
                              text:
                                  'I agree to receive SMS/text messages from '
                                  '${AppStrings.appName} at the phone number '
                                  'provided above for account verification '
                                  '(one-time passwords). Message frequency '
                                  'varies based on verification requests. '
                                  'Msg & data rates may apply. '
                                  'Reply STOP to cancel, HELP for help.',
                              fontFamily: AppStrings.fontFamilyManrope,
                              color: AppColors.grey929292,
                              textSize: 16.spMin,
                              fontWeight: FontWeight.w400,
                              lineHeight: 1.3,
                            ),
                          ),
                        ],
                      ),
                      yHeight(25.h),
                      CommonButton(
                        title: AppStrings.signUpButton,
                        onPressed: controller.submitSignup,
                      ),
                      yHeight(15.h),
                      Center(child: alreadyAccount()),
                      yHeight(24.h),
                    ],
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

Widget termsAndPrivacyText() {
  return Text.rich(
    TextSpan(
      text: '${AppStrings.byProceedingAgree}\n',
      style: TextStyle(
        color: AppColors.grey929292,
        fontFamily: AppStrings.fontFamilyManrope,
        fontSize: 16.spMin,
        fontWeight: FontWeight.w400,
        height: 1.12,
      ),
      children: [
        TextSpan(
          text: AppStrings.termsConditions,
          style: TextStyle(
            color: AppColors.amaranth,
            fontWeight: FontWeight.w700,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => Get.toNamed(Routes.TERM_CONDITION),
        ),
        const TextSpan(text: ' and '),
        TextSpan(
          text: AppStrings.privacyPolicy,
          style: TextStyle(
            color: AppColors.amaranth,
            fontWeight: FontWeight.w600,
            height: 1.35,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => Get.toNamed(Routes.PRIVACY_POLICY),
        ),
      ],
    ),
  );
}

Widget alreadyAccount() {
  return Center(
    child: CommonRichText(
      normalText: AppStrings.alreadyHaveAnAccount,
      actionText: AppStrings.signIn,
      onTap: () => Get.toNamed(Routes.AUTH_LOGIN),
    ),
  );
}
