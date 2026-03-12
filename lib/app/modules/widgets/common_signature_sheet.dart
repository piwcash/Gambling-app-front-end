import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import '../pro/pro_agreement/pro_agreement_controller.dart';

Widget commonSignatureSheet(ProAgreementController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: AppStrings.signAgreement,
        textSize: 24.spMin,
        fontFamily: AppStrings.fontFamilySFPro,
        fontWeight: FontWeight.w600,
        color: AppColors.blue030712,
      ),
      yHeight(15.h),
      AppText(
        text: AppStrings.drawYourSignatrue,
        textSize: 20.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue101828,
      ),
      yHeight(20.spMin),
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: DottedBorder(
          options: RectDottedBorderOptions(
            dashPattern: const [8, 5],
            strokeWidth: 3,
            color: AppColors.greyD1D5DC,
          ),
          child: SizedBox(
            height: Get.height * .15,
            width: double.infinity,
            child: SfSignaturePad(
              key: controller.signaturePadKey,
              minimumStrokeWidth: 1,
              maximumStrokeWidth: 3,
              strokeColor: AppColors.black,
            ),
          ),
        ),
      ),
      yHeight(15.spMin),
      GestureDetector(
        onTap: () {
          controller.signaturePadKey.currentState?.clear();
        },
        child: AppAssets.iconsClearSignature.svg(),
      ),
      CustomButton(
        height: 45,
        backGroundColor: AppColors.yellowFDC700,
        borderRadius: 12,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        textFontWeight: FontWeight.w500,
        textSize: 16.spMin,
        title: AppStrings.signAgreement,
        onTap: () => controller.getSignatureFile(),
      ).paddingSymmetric(vertical: 15.h),
    ],
  ).paddingSymmetric(horizontal: 18.w, vertical: 10.h);
}
