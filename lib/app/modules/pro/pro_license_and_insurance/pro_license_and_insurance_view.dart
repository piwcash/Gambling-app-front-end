import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/section_title_with_badge.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/modules/widgets/upload_document_card_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_license_and_insurance_controller.dart';

class ProLicenseAndInsuranceView
    extends GetView<ProLicenseAndInsuranceController> {
  const ProLicenseAndInsuranceView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProLicenseAndInsuranceController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.licenseAndInsurance,
        currentStep: 3,
        subtitle: AppStrings.thisInfoBuild,
        title: AppStrings.licenseAndInsuranceVerification,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.verticalSpace,

              Divider(thickness: 2, color: AppColors.orangeF9A200),
              20.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsShield.svg(),
                title: AppStrings.professionalLicense,
                badgeText: AppStrings.required,
                badgeColor: AppColors.orangeF9A200,
              ),
              10.verticalSpace,

              AppText(
                text: AppStrings.licenseDocument,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,

              UploadDocumentCard(
                title: AppStrings.clickToUploadLicense,
                subtitle: AppStrings.licenseFileTypes,
                onTap: () {
                  // open file picker
                },
              ),
              10.verticalSpace,

              //license number and issuing state side by side
              Row(
                children: [
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.licenseNumberController,
                      title: AppStrings.licenseNumber,
                      hintText: AppStrings.licenseNumber,
                    ),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.issuingStateController,
                      title: AppStrings.issuingState,
                      hintText: AppStrings.issuingState,
                    ),
                  ),
                ],
              ),
              5.verticalSpace,

              //EXPIRY DATE
              CustomTitleTextfieldWidget(
                controller: controller.expirationDateController,
                title: AppStrings.expirationDate,
                hintText: AppStrings.mmddyyyy,
              ), // //FULL NAME

              Divider(thickness: 2, color: AppColors.purple155DFC),
              5.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsCheckShield.svg(),
                title: AppStrings.liabilityInsurance,
                badgeText: AppStrings.recommended,
                badgeColor: AppColors.purple155DFC,
              ),
              8.verticalSpace,

              AppText(
                text: AppStrings.insuranceCertificate,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,

              UploadDocumentCard(
                title: AppStrings.clickToUploadInsuranceCertificate,
                subtitle: AppStrings.licenseFileTypes,
                onTap: () {
                  // open file picker
                },
              ),
              8.verticalSpace,

              //ISURANCE PROVIDER AND POLICY NUMBER SIDE BY SIDE
              Row(
                children: [
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.insuranceProviderController,
                      title: AppStrings.insuranceProvider,
                      hintText: AppStrings.insuranceProvider,
                    ),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.policyNumberController,
                      title: AppStrings.policyNumber,
                      hintText: AppStrings.policyNumber,
                    ),
                  ),
                ],
              ),

              8.verticalSpace,

              //COVERAGE AMOUNT AND EXPIRATION DATE SIDE BY SIDE
              Row(
                children: [
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.coverageAmountController,
                      title: AppStrings.coverageAmount,
                      hintText: AppStrings.coverageAmount,
                    ),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.expirationDateController,
                      title: AppStrings.expirationDate,
                      hintText: AppStrings.mmddyyyy,
                    ),
                  ),
                ],
              ),

              8.verticalSpace,

              Divider(thickness: 2, color: AppColors.green00C951),
              5.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsSurety.svg(),
                title: AppStrings.suretyBond,
                badgeText: AppStrings.optional,
                badgeColor: AppColors.green00C951,
              ),
              8.verticalSpace,

              AppText(
                text: AppStrings.bondCertificate,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,

              UploadDocumentCard(
                title: AppStrings.clickToUploadBondCertificate,
                subtitle: AppStrings.licenseFileTypes,
                onTap: () {
                  // open file picker
                },
              ),
              8.verticalSpace,

              CustomTitleTextfieldWidget(
                controller: controller.bondProviderController,
                title: AppStrings.bondProvider,
                hintText: AppStrings.bondProvider,
              ),

              CustomTitleTextfieldWidget(
                controller: controller.bondAmountController,
                title: AppStrings.bondAmount,
                hintText: AppStrings.bondAmount,
              ),

              // CustomTitleTextfieldWidget(
              //   controller: controller.fullNameTextController,
              //   title: AppStrings.fullName,
              //   hintText: AppStrings.enterFullName,
              // ),

              // //PHONE NUMBER
              // CustomTitleTextfieldWidget(
              //   controller: controller.phoneTextController,
              //   title: AppStrings.phoneNumber,
              //   hintText: AppStrings.enterPhoneNumber,
              // ),

              // //EXPERIENCE
              // CustomTitleTextfieldWidget(
              //   controller: controller.experienceTextController,
              //   title: AppStrings.experience,
              //   hintText: AppStrings.enterExperience,
              // ),

              // //DESCRIPTION
              // CustomTitleTextfieldWidget(
              //   controller: controller.descriptionTextController,
              //   title: AppStrings.aboutDescription,
              //   hintText: AppStrings.tellUsAboutYourself,

              //   maxLines: 3,
              // ),
              CustomButton(
                title: AppStrings.nextStep,
                onTap: () {
                  Get.toNamed(Routes.PRO_CREATE_PAYMENT);
                },
              ),
              SizedBox(height: context.height * .05),
            ],
          ),
        ),
      ),
    );
  }
}
