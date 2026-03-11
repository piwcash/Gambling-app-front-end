import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_signature.dart';
import '../../../../widgets/custom_button.dart';



class CustomerPreviewAgreementWidget extends StatelessWidget {
  const CustomerPreviewAgreementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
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
                    _serviceAgreement(),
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
                      text: "Jane Doe",
                    ),
                    partiesSubText(
                      icon: AppAssets.iconsEmail.svg(),
                      text: "jane.doe@example.com",
                    ),
                    partiesSubText(
                      icon: AppAssets.iconsLocation.svg(),
                      text: "123 Main St, New York, NY 10001",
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
                      text: "Jane Doe",
                    ),
                    partiesSubText(
                      icon: AppAssets.iconsEmail.svg(),
                      text: "jane.doe@example.com",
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
                      subtitle: "Bathroom Remodel",
                    ),
                    yHeight(20.h),
                    scopeOfWorkSub(
                      title: AppStrings.category,
                      subtitle: "Construction & Renovation",
                    ),
                    yHeight(20.h),
                    scopeOfWorkSub(
                      title: AppStrings.location,
                      subtitle: "Brooklyn, NY",
                    ),
                    yHeight(20.h),
                    scopeOfWorkSub(
                      title: AppStrings.description,
                      subtitle:
                      "Bathroom renovation with new fixtures and tiling",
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
                      subtitle: "2024-11-20",
                    ),
                    yHeight(20.h),
                    scopeOfWorkSub(
                      title: AppStrings.completionDate,
                      subtitle: "2024-12-05",
                    ),
                    yHeight(20.h),
                    scopeOfWorkSub(
                      title: AppStrings.location,
                      subtitle: "Brooklyn, NY",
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
                          text: "\$4,500",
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
          // Change order
          CustomButton(
            title: AppStrings.changeOrder,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textSize: 18.spMin,
            textFontWeight: FontWeight.w500,
          ),
        ],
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
Widget _serviceAgreement() {
  return Column(
    children: [
      AppText(
        text: "Agreement ID: AGR-2",
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
      yHeight(10.spMin),
      AppText(
        text: "Created: 2024-11-10",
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
