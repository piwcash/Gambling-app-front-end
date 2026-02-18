import 'package:capturepro/app/modules/otp_verification/otp_verification_controller.dart';
import 'package:capturepro/app/modules/widgets/back_button_scaffold.dart';
import 'package:capturepro/app/modules/widgets/custom_resend_otp_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/logo_title_subtitle_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(OtpVerificationController());
    return BackButtonScaffold(
      child: Column(
        children: [
          LogoTitleSubtitleWidget(
            icon: AppAssets.iconsOtp,
            subtitle: AppStrings.enterTheCodeSent,
            title: AppStrings.otpVerification,
          ),
          20.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: PinCodeTextField(
              appContext: context,
              length: 4,
              controller: controller.otpController,
              focusNode: controller.otpFocusNode,
              keyboardType: TextInputType.number,
              autoFocus: true,
              animationType: AnimationType.fade,
              enableActiveFill: false,
              cursorColor: AppColors.yellowD08700,
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(10),
                fieldHeight: 55,
                fieldWidth: 55,
                activeColor: AppColors.greyE5E7EB,
                selectedColor: AppColors.yellowD08700,
                inactiveColor: AppColors.greyE5E7EB,
                borderWidth: 1,
              ),
              onChanged: (_) {},
            ),
          ),
          10.verticalSpace,
          ResendOtpText(
            onTap: () {
              controller.resendOtpCall();
            },
          ),
          10.verticalSpace,

          CustomButton(
            title: AppStrings.verify,
            textSize: 18.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textFontWeight: FontWeight.w500,
            onTap: () {
              controller.onOtpCompleted(controller.otpController.text);
              // Get.toNamed(Routes.RESET_PASSWORD);
            },
          ),
        ],
      ),
    );
  }
}
