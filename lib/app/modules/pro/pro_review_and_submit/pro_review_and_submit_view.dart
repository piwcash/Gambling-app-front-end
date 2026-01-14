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
import 'package:capturepro/app/modules/widgets/surety_bond_section_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_review_and_submit_controller.dart';

class ProReviewAndSubmitView extends GetView<ProReviewAndSubmitController> {
  const ProReviewAndSubmitView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProReviewAndSubmitController());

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
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              10.verticalSpace,

              /// 🔹 ACCOUNT INFO
              ProfileSectionWidget(
                name: controller.name,
                email: controller.email,
                imageUrl: controller.profileImage,
                onEdit: () {
                  Get.toNamed(Routes.PRO_COMPLETE_PROFILE);
                  // navigate to edit profile
                },
                bio: "Passionate about helping others achieve their goals.",
                experience: "10 Years experience",
                phone: "+1 9584785968",
              ),

              20.verticalSpace,

              /// 🔹 BUSINESS INFO
              BusinessInfoSectionWidget(
                businessName: "Shopify Inc.",
                home: "Home",
                address: "123 Market St, San Francisco, CA",
                cleaning: "Cleaning",
                rateType: "Hourly/ daily rate",
                description:
                    "Describe your services, specializations, and what makes your business unique...",
                onEdit: () {
                  Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
                },
              ),

              20.verticalSpace,

              /// 🔹 License and insurance
              LicenseAndInsuranceSectionWidget(
                address: "CA",
                date: "10/05/2025",
                id: "ABC123456",
                img:
                    "https://s7d9.scene7.com/is/image/statepa/real%20id-compliant%20non-commercial%20drivers%20license-1?ts=1726663078486&dpr=off",

                onEdit: () {
                  Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                },
              ),
              20.verticalSpace,

              LiabilityInsuranceSectionWidget(
                insuranceProvider: "State Farm",
                policyNumber: "LIAB-987654321",
                expiryDate: "10/05/2025",
                coverageAmount: "\$1,000,000",
                img:
                    "https://s7d9.scene7.com/is/image/statepa/real%20id-compliant%20non-commercial%20drivers%20license-1?ts=1726663078486&dpr=off",
                onEdit: () {
                  Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                },
              ),

              20.verticalSpace,

              SuretyBondSectionWidget(
                bondAmount: "\$500,000",
                bondProvider: "ABC Surety Company",
                img:
                    "https://s7d9.scene7.com/is/image/statepa/real%20id-compliant%20non-commercial%20drivers%20license-1?ts=1726663078486&dpr=off",

                onEdit: () {
                  Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                },
              ),

              20.verticalSpace,

              // /// 🔹 IDENTITY
              // IdentityVerificationSectionWidget(
              //   isVerified: controller.isVerified,
              // ),
              // 20.verticalSpace,

              /// 🔹 BANK DETAILS
              BankDetailsSectionWidget(
                bankName: "Chase Bank",
                accountNumber: "123 5647 898",
                routingNumber: "0000 0000 0000",
                accountHolderName: "John Smith",
                onEdit: () {
                  Get.toNamed(Routes.PRO_CREATE_PAYMENT);
                },
              ),

              20.verticalSpace,

              Obx(
                () => ConsentCardWidget(
                  title: AppStrings.iAgreeToTerms,
                  subtitle: AppStrings.byClickThisBox,
                  value: controller.isAgree.value,
                  onChanged: (val) {
                    controller.isAgree.value = val;
                  },
                ),
              ),
              20.verticalSpace,

              Obx(
                () => ConsentCardWidget(
                  title: AppStrings.consentToBackground,
                  subtitle: AppStrings.consentDescription,
                  value: controller.isConsentGiven.value,
                  onChanged: (val) {
                    controller.isConsentGiven.value = val;
                  },
                ),
              ),

              20.verticalSpace,
              NextStepsInfoCard(
                title: AppStrings.whatNext,
                description: AppStrings.nextStepInfo,
              ),
              20.verticalSpace,

              CustomButton(
                title: AppStrings.nextStep,
                onTap: () {
                  // submit / next
                },
              ),

              20.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
