import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/bank_details_section_widget.dart';
import 'package:capturepro/app/modules/widgets/business_info_section_widget.dart';
import 'package:capturepro/app/modules/widgets/consent_card_widget.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/liability_insurance_section_widget.dart';
import 'package:capturepro/app/modules/widgets/license_and_insurance_section_widget.dart';
import 'package:capturepro/app/modules/widgets/next_step_info_card_widget.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/profile_section_widget.dart';
import 'package:capturepro/app/modules/widgets/review_submit_shimmer.dart';
import 'package:capturepro/app/modules/widgets/surety_bond_section_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'pro_review_and_submit_controller.dart';

class ProReviewAndSubmitView extends GetView<ProReviewAndSubmitController> {
  const ProReviewAndSubmitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.finalStep,
        currentStep: 5,
        subtitle: AppStrings.pleaseReviewYourInfo,
        title: AppStrings.reviewAndSubmit,
        totalSteps: 5,
        onBack: Get.back,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: GetBuilder<ProReviewAndSubmitController>(
            init: ProReviewAndSubmitController(),
            builder: (controller) => Column(
              children: [
                if (controller.isLoadReviewSubmit.value) ...{
                  ReviewSubmitShimmer(),
                } else ...{
                  /// 🔹 ACCOUNT INFO
                  ProfileSectionWidget(
                    name: controller.profileModel!.data!.fullName!,
                    email: controller.profileModel!.data!.email!,
                    imageUrl:
                    '${Constants.profilePhotoPathUrl}/${controller.profileModel!.data!.photo}',
                    bio: controller.profileModel!.data!.bio!.capitalize!,
                    experience: controller.profileModel!.data!.experience!,
                    phone: controller.profileModel!.data!.mobile!,
                    onEdit: () {
                      Get.toNamed(Routes.PRO_COMPLETE_PROFILE);
                      // navigate to edit profile
                    },
                  ),

                  20.verticalSpace,

                  /// 🔹 BUSINESS INFO
                  BusinessInfoSectionWidget(
                    businessName: controller
                        .profileModel!
                        .data!
                        .businessName!
                        .capitalize!,
                    address: controller.profileModel!.data!.location!,
                    cleaning: controller
                        .profileModel!
                        .data!
                        .specialization!
                        .first
                        .categoryName!,
                    rateType: controller.profileModel!.data!.hourlyRate
                        .toString(),

                    onEdit: () {
                      Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
                    },
                  ),

                  20.verticalSpace,

                  /// 🔹 License and insurance
                  LicenseAndInsuranceSectionWidget(
                    address: controller
                        .profileModel!
                        .data!
                        .documents![0]
                        .issuingState!
                        .toUpperCase(),
                    date: controller
                        .profileModel!
                        .data!
                        .documents![0]
                        .expirationDate!,
                    id: controller.profileModel!.data!.documents![0].number!,
                    img:
                    "${Constants.profileFilePathUrl}/${controller.profileModel!.data!.documents![0].file!}",

                    onEdit: () {
                      Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                    },
                  ),
                  20.verticalSpace,

                  LiabilityInsuranceSectionWidget(
                    insuranceProvider: controller
                        .profileModel!
                        .data!
                        .documents![1]
                        .provider!
                        .capitalize!,
                    policyNumber:
                    controller.profileModel!.data!.documents![1].number!,
                    expiryDate: controller
                        .profileModel!
                        .data!
                        .documents![1]
                        .expirationDate!,
                    coverageAmount:
                    "\$ ${controller.profileModel!.data!.documents![1].amount}",
                    img:
                    "${Constants.profileFilePathUrl}/${controller.profileModel!.data!.documents![1].file!}",
                    onEdit: () {
                      Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                    },
                  ),

                  20.verticalSpace,

                  if (controller.profileModel!.data!.documents![2].provider !=
                      null) ...{
                    SuretyBondSectionWidget(
                      bondAmount:
                      "\$${controller.profileModel!.data!.documents![2].amount}",
                      bondProvider: controller
                          .profileModel!
                          .data!
                          .documents![2]
                          .provider!,
                      img:
                      "${Constants.profileFilePathUrl}/${controller.profileModel!.data!.documents![2].file!}",

                      onEdit: () {
                        Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                      },
                    ),

                    20.verticalSpace,
                  },

                  /// 🔹 BANK DETAILS
                  BankDetailsSectionWidget(
                    bankName:
                    controller.profileModel!.data!.bank!.first.bankName!,
                    accountNumber:
                    "**** **** ${controller.profileModel!.data!.bank!.first.last4!}",
                    // routingNumber: "0000 0000 0000",
                    // accountHolderName: "John Smith",
                    onEdit: () {
                      Get.toNamed(Routes.PRO_CREATE_PAYMENT);
                    },
                  ),

                  20.verticalSpace,

                  ConsentCardWidget(
                    title: AppStrings.iAgreeToTerms,
                    subtitle: AppStrings.byClickThisBox,
                    value: controller.isAgree.value,
                    onChanged: (val) {
                      controller.isAgree.value = val;
                      controller.update();
                    },
                  ),
                  20.verticalSpace,

                  ConsentCardWidget(
                    title: AppStrings.consentToBackground,
                    subtitle: AppStrings.consentDescription,
                    value: controller.isConsentGiven.value,
                    onChanged: (val) {
                      controller.isConsentGiven.value = val;
                      controller.update();
                    },
                  ),

                  20.verticalSpace,
                  NextStepsInfoCard(
                    title: AppStrings.whatNext,
                    description: AppStrings.nextStepInfo,
                  ),
                  20.verticalSpace,

                  CustomButton(
                    title: AppStrings.submit,
                    onTap: () {
                      if (controller.verifyReviewSubmit()) {
                        Get.toNamed(Routes.PRO_BOTTOM_NAVBAR);
                      }
                    },
                  ),
                  20.verticalSpace,
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}
