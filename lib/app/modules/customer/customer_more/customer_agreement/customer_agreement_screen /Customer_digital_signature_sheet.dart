import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_controller.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import '../../../../../common/util/exports.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_check_box_richtext.dart';

class CustomerDigitalSignatureSheet
    extends GetView<CustomerAgreementController> {
  const CustomerDigitalSignatureSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomerAgreementController>(
      builder: (controller) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAssets.iconsDigitalSignature.svg(),
            yHeight(2.spMin),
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
                    // Agreement Summary Section
                    _buildAgreementSummary(controller),
                    yHeight(10.spMin),
                    AppAssets.iconsLine.svg(),
                    yHeight(10.spMin),
                    // Milestones Summary
                    _buildMilestonesSummary(controller),
                    yHeight(15.spMin),
                    AppAssets.iconsLine.svg(),
                    yHeight(15.spMin),
                    // Signature Area Title
                    _title(AppStrings.drawYourSignatrue),
                    yHeight(10.spMin),
                    // Signature Area
                    _signatureArea(controller),
                    yHeight(15.spMin),
                    // Clear Signature Button
                    GestureDetector(
                      onTap: () {
                        controller.clearSignature();
                      },
                      child: AppAssets.iconsClearSignature.svg(),
                    ),
                    yHeight(15.spMin),
                    AppAssets.iconsLine.svg(),
                    yHeight(10.spMin),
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
                    // Cancel Button
                    CustomButton(
                      title: AppStrings.cancel,
                      backGroundColor: AppColors.white,
                      borderRadius: 12,
                      borderWidth: 1,
                      textSize: 16.spMin,
                      textFontWeight: FontWeight.w500,
                      borderColor: AppColors.greyD1D5DC,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      onTap: () => Get.back(),
                    ),
                    yHeight(20.spMin),
                    // Sign Agreement Button
                    Obx(
                      () => CustomButton(
                        backGroundColor: AppColors.yellowFDC700,
                        borderRadius: 12,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        textFontWeight: FontWeight.w500,
                        textSize: 16.spMin,
                        title: AppStrings.signAgreement,
                        isLoading: controller.isSubmittingAgreement.value,
                        onTap: controller.isSubmittingAgreement.value
                            ? null
                            : () async {
                                // Capture signature file
                                final signatureFile = await controller
                                    .getSignatureFile();
                                if (signatureFile != null) {
                                  // Submit agreement with signature
                                  await controller
                                      .submitAgreementWithSignature();
                                }
                              },
                      ),
                    ),
                    yHeight(10.spMin),
                  ],
                ).paddingSymmetric(horizontal: 18.w, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build agreement summary card
  Widget _buildAgreementSummary(CustomerAgreementController controller) {
    final summary = controller.getAgreementSummary();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.spMin),
      decoration: BoxDecoration(
        color: AppColors.blueEFF6FF,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.blueBEDBFF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _summaryRow('Agreement', summary['title'] ?? ''),
          yHeight(8.spMin),
          _summaryRow('Provider', summary['providerName'] ?? ''),
          yHeight(8.spMin),
          _summaryRow('Total Amount', summary['totalAmount'] ?? ''),
          yHeight(8.spMin),
          _summaryRow('Start Date', summary['startDate'] ?? ''),
          yHeight(8.spMin),
          _summaryRow('End Date', summary['endDate'] ?? ''),
        ],
      ),
    );
  }

  /// Build milestones summary
  Widget _buildMilestonesSummary(CustomerAgreementController controller) {
    if (controller.paymentMilestones.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: 'Payment Milestones Summary',
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
          textSize: 16.spMin,
        ),
        yHeight(12.spMin),
        ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.paymentMilestones.length,
          itemBuilder: (context, index) {
            final milestone = controller.paymentMilestones[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 8.0.spMin),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: '${index + 1}.',
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    textSize: 14.spMin,
                    color: AppColors.grey6A7282,
                  ),
                  xWidth(8.spMin),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: milestone.description,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          textSize: 14.spMin,
                        ),
                        yHeight(4.spMin),
                        AppText(
                          text: '\$${milestone.amount}',
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w600,
                          textSize: 14.spMin,
                          color: AppColors.blue1E2939,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  /// Summary row helper
  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: label,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w400,
          textSize: 14.spMin,
          color: AppColors.grey6A7282,
        ),
        AppText(
          text: value,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w600,
          textSize: 14.spMin,
          color: AppColors.blue1E2939,
        ),
      ],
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
