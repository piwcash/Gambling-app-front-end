import 'dart:ui' as ui;

import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_controller.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../../../common/util/exports.dart';
import '../../../../../common/util/extensions.dart';
import '../../../../../constants/app_colors.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_check_box_richtext.dart';
import '../customer_agreement_controller.dart';


class CustomerDigitalSignatureWidget extends GetView<CustomerAgreementController> {
  const CustomerDigitalSignatureWidget({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomerAgreementController>(

      builder: (controller) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAssets.iconsDigitalSignature.svg(),
            yHeight(10.spMin),
            Material(
              elevation: 0.5,
              shadowColor: AppColors.black,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title(AppStrings.drawYourSignatrue),
                    yHeight(20.spMin),
                    _signatureArea(controller),
                    yHeight(15.spMin),

                    GestureDetector(
                      onTap: () {
                        controller.signaturePadKey.currentState!.clear();
                      },
                      child: AppAssets.iconsClearSignature.svg(),
                    ),
                    yHeight(15.spMin),
                    AppAssets.iconsLine.svg(),
                    yHeight(20.spMin),

                    // Agreement confirmation
                    _title(AppStrings.agreementConfirmation),
                    yHeight(20.spMin),
                    // Terms and condition
                    CustomCheckboxRichText(
                      value: controller.acceptTerms,
                      onChanged: (val) => controller.updateAcceptTerms(),
                      textSpans: _termsTextSpans(),
                    ),
                    yHeight(13.spMin),

                    // Payment agreement
                    CustomCheckboxRichText(
                      value: controller.paymentTerms,
                      onChanged: (val) => controller.updatePaymentTerms(),
                      textSpans: _paymentTermText(AppStrings.paymentTerm),
                    ),
                    yHeight(13.spMin),

                    // Legal binding
                    CustomCheckboxRichText(
                      value: controller.legalBinding,
                      onChanged: (val) => controller.updateLegalBinding(),
                      textSpans: _paymentTermText(AppStrings.legalTerms),
                    ),

                    yHeight(20.spMin),
                    CustomButton(
                      title: AppStrings.cancel,
                      backGroundColor: AppColors.white,
                      borderRadius: 12,
                      borderWidth: 1,
                      textSize: 16.spMin,
                      textFontWeight: FontWeight.w500,
                      borderColor: AppColors.greyD1D5DC,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                    yHeight(20.spMin),
                    CustomButton(
                      backGroundColor: AppColors.yellowFDC700,
                      borderRadius: 12,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      textFontWeight: FontWeight.w500,
                      textSize: 16.spMin,
                      title: AppStrings.signAgreement,
                    ),
                    yHeight(10.spMin),
                  ],
                ).paddingSymmetric(horizontal: 15, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _title(String title) {
  return AppText(
    text: title,
    textSize: 20.spMin,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    fontWeight: FontWeight.w500,
    color: AppColors.blue101828,
  );
}

Widget _signatureArea(CustomerAgreementController controller) {
  return ClipRRect(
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
  );
}

List<TextSpan> _termsTextSpans() {
  return [
    TextSpan(
      text: AppStrings.agreementTerms,
      style: TextStyle(
        color: AppColors.blue101828,
        fontWeight: FontWeight.w400,
        fontSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
    TextSpan(
      text: AppStrings.termsAndConditions,
      style: TextStyle(
        color: AppColors.yellowA65F00,
        fontWeight: FontWeight.w500,
        fontSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
      recognizer: TapGestureRecognizer()..onTap = () {},
    ),
    TextSpan(
      text: AppStrings.ofThisAgreement,
      style: TextStyle(
        color: AppColors.blue101828,
        fontWeight: FontWeight.w400,
        fontSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}


List<TextSpan> _paymentTermText(String? text) {
  return [
    TextSpan(
      text: text,
      style: TextStyle(
        color: AppColors.blue101828,
        fontWeight: FontWeight.w400,
        fontSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}
