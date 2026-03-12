import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_agreement/pro_agreement_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_signature_sheet.dart';
import 'package:capturepro/app/modules/widgets/custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/common_signature.dart';
import '../../../widgets/custom_button.dart';

class PreviewAgreementWidget extends StatelessWidget {
  const PreviewAgreementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GetBuilder<ProAgreementController>(
        builder: (controller) => Column(
          children: [
            // SERVICE AGREEMENT
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _serviceAgreementHeader(),
                      yHeight(10.h),
                      _serviceAgreement(
                        createDate:
                            controller.proAgreementDetail?.data?.createdAt,
                        agID:
                            controller.proAgreementDetail?.data?.agreementId ??
                            "",
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 10),
            // PARTIES TO THE AGREEMENT
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.PartiesAgreement,
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                      ),
                      yHeight(35.h),
                      AppText(
                        text: AppStrings.customer,
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blue4A5565,
                      ),
                      yHeight(5.h),
                      partiesSubText(
                        icon: AppAssets.iconsUser.svg(),
                        text:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.customerName
                                ?.capitalize ??
                            "",
                      ),
                      partiesSubText(
                        icon: AppAssets.iconsEmail.svg(),
                        text:
                            controller.proAgreementDetail?.data?.customerEmail!
                                .toLowerCase() ??
                            "",
                      ),
                      partiesSubText(
                        icon: AppAssets.iconsLocation.svg(),
                        text:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.customerLocation ??
                            "",
                      ),
                      yHeight(30.h),
                      AppText(
                        text: AppStrings.professionalServices,
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blue4A5565,
                      ),
                      yHeight(5.h),
                      partiesSubText(
                        icon: AppAssets.iconsUser.svg(),
                        text:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.providerName
                                ?.capitalize ??
                            "",
                      ),
                      partiesSubText(
                        icon: AppAssets.iconsEmail.svg(),
                        text:
                            controller.proAgreementDetail?.data?.providerEmail
                                ?.toLowerCase() ??
                            "",
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 15),

            // 1. SCOPE OF WORK
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.scopeOfWork,
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.projectTitle,
                        subtitle:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.project!
                                .title!
                                .capitalize ??
                            "",
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.category,
                        subtitle:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.project!
                                .category ??
                            "",
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.location,
                        subtitle:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.project!
                                .location! ??
                            "",
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.description,
                        subtitle:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.project!
                                .description
                                ?.capitalize ??
                            "",
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 15),

            // 2. PROJECT TIMELINE
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.projectTimeLine,
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.starDate,
                        subtitle: dateFormatSlash(
                          controller.proAgreementDetail?.data?.project?.date ??
                              "",
                        ),
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.completionDate,
                        subtitle: dateFormatSlash(
                          controller
                                  .proAgreementDetail
                                  ?.data
                                  ?.project
                                  ?.deadlineDate ??
                              "",
                        ),
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.location,
                        subtitle:
                            controller
                                .proAgreementDetail
                                ?.data
                                ?.project!
                                .location! ??
                            "",
                      ),
                      yHeight(20.h),
                      AppText(
                        text: AppStrings.serviceProviderAgrees,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 15),

            // 3. Payment Terms
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.greenB9F8CF.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.greenB9F8CF, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: "3. Payment Terms",
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppStrings.totalAmount,
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          AppText(
                            text:
                                "\$${double.parse(controller.proAgreementDetail?.data?.totalAmount!.toString() ?? "").toStringAsFixed(0)}",
                            textSize: 24.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blue101828,
                          ),
                        ],
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: AppStrings.paymentStructure,
                        subtitle: "50% upfront, 50% upon completion",
                      ),
                      yHeight(10.h),
                      AppAssets.iconsPaymentScript.svg(),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 10),

            // 4. Signature
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 1,
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: "4. Signatures",
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(15.h),
                      AppText(
                        text:
                            "By signing below, both parties acknowledge that they have read, understood, and agree to be bound by the terms and conditions of this agreement.",
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),

                      yHeight(15.h),
                      SignatureCard(
                        title: AppStrings.customerSignature,
                        name: "John Deo",
                        signedDate: "11/18/2025",
                      ),
                      yHeight(15.h),
                      SignatureCard(
                        title: AppStrings.professionalSignature,
                        name: "John Deo",
                        signedDate: "11/18/2025",
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 15),

            // Reject & Accept
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    height: 43,
                    title: AppStrings.rejected,
                    backGroundColor: AppColors.white,
                    borderRadius: 12,
                    borderWidth: 1,
                    textSize: 16.spMin,
                    textFontWeight: FontWeight.w500,
                    borderColor: AppColors.greyD1D5DC,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                  ),
                ),
                15.horizontalSpace,
                Expanded(
                  child: CustomButton(
                    height: 43,
                    backGroundColor: AppColors.yellowFDC700,
                    borderRadius: 12,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    textFontWeight: FontWeight.w500,
                    textSize: 16.spMin,
                    title: AppStrings.accepted,
                    onTap: () {
                      controller.acceptedAgreementCall();
                      // print(controller.signaturToFile);
                      // BottomSheetCommon.showSheet(
                      //   commonSignatureSheet(controller),
                      //   context: context,
                      // );
                    },
                  ),
                ),
              ],
            ).paddingSymmetric(vertical: 10.h),
          ],
        ),
      ),
    );
  }
}

/// Services AgreemenT ---
Widget _serviceAgreementHeader() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      AppText(
        text: "SERVICE AGREEMENT",
        textSize: 18.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
      ),
      _signatureStatus(),
    ],
  );
}

/// Signature status
Widget _signatureStatus() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: AppColors.yellowD08700.withValues(alpha: .07),
      border: Border.all(color: AppColors.yellowD08700),
    ),
    padding: const EdgeInsets.all(5),
    child: AppText(
      text: "Pending signature",
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.grey733E0A,
    ),
  );
}

/// Service agreement
Widget _serviceAgreement({String? agID, String? createDate}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text:
            "Agreement ID: ${agID!.length >= 9 ? agID.substring(0, 9) : agID}",
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
      yHeight(10.spMin),
      AppText(
        text: "Created: ${dateFormatSlash(createDate ?? "")}",
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
    ],
  );
}

// PARTIES SECTION ---
Widget partiesSubText({required Widget icon, required String text}) {
  return Row(
    children: [
      icon,
      xWidth(8.w),
      AppText(
        text: text,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue101828,
      ),
    ],
  ).paddingSymmetric(vertical: 8);
}

// 1. Scope of work
Widget scopeOfWorkSub({required String title, required String subtitle}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: title,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
      yHeight(10.spMin),
      AppText(
        text: subtitle,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue101828,
      ),
    ],
  );
}
