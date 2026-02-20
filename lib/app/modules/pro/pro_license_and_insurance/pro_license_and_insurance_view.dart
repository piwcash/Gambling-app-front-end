import 'dart:io';

import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/section_title_with_badge.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/modules/widgets/upload_document_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(thickness: 2, color: AppColors.orangeF9A200),
              10.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsShield.svg(),
                title: AppStrings.professionalLicense,
                badgeText: AppStrings.required,
                badgeColor: AppColors.orangeF9A200,
              ),
              15.verticalSpace,

              AppText(
                text: AppStrings.licenseDocument,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,
              Obx(() {
                return controller.licenseImg.value.isNotEmpty
                    ? GestureDetector(
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'license',
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.file(
                            File(controller.licenseImg.value),
                            fit: BoxFit.cover,
                            height: 110.h,
                            width: double.infinity,
                          ),
                        ),
                      )
                    : UploadDocumentCard(
                        title: AppStrings.clickToUploadLicense,
                        subtitle: AppStrings.licenseFileTypes,
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'license',
                        ),
                      );
              }),
              10.verticalSpace,

              //license number and issuing state side by side
              Row(
                children: [
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.licenseNumberController,
                      title: AppStrings.licenseNumber,
                      hintText: AppStrings.licenseNumber,
                      maxLength: 10,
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

              //EXPIRY DATE
              CustomTitleTextfieldWidget(
                controller: controller.expirationDateController,
                title: AppStrings.expirationDate,
                hintText: AppStrings.mmddyyyy,
                readOnly: true,
                onTapOnTextfield: () async {
                  DateTime initialDate = DateTime.now();
                  final selectedDate = await showCustomDatePicker(
                    context,
                    false,
                    initialDate: initialDate,
                  );
                  if (selectedDate != null) {
                    controller.expirationDateController.text = DateFormat(
                      'MM-dd-yyyy',
                    ).format(selectedDate);
                  }
                },
              ), // //FULL NAME

              Divider(thickness: 2, color: AppColors.purple155DFC),
              10.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsCheckShield.svg(),
                title: AppStrings.liabilityInsurance,
                badgeText: AppStrings.recommended,
                badgeColor: AppColors.purple155DFC,
              ),
              10.verticalSpace,

              AppText(
                text: AppStrings.insuranceCertificate,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,
              Obx(() {
                return controller.insuranceImg.value.isNotEmpty
                    ? GestureDetector(
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'insurance',
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.file(
                            File(controller.insuranceImg.value),
                            fit: BoxFit.cover,
                            height: 150,
                            width: double.infinity,
                          ),
                        ),
                      )
                    : UploadDocumentCard(
                        title: AppStrings.clickToUploadInsuranceCertificate,
                        subtitle: AppStrings.licenseFileTypes,
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'insurance',
                        ),
                      );
              }),

              15.verticalSpace,

              //ISURANCE PROVIDER AND POLICY NUMBER SIDE BY SIDE
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      maxLength: 10,
                      hintText: AppStrings.policyNumber,
                    ),
                  ),
                ],
              ),

              //COVERAGE AMOUNT AND EXPIRATION DATE SIDE BY SIDE
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.coverageAmountController,
                      title: AppStrings.coverageAmount,
                      hintText: AppStrings.coverageAmount,
                      inputType: TextInputType.number,
                    ),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: CustomTitleTextfieldWidget(
                      controller: controller.expirationDateInsuranceController,
                      title: AppStrings.expirationDate,
                      hintText: AppStrings.mmddyyyy,
                      readOnly: true,
                      onTapOnTextfield: () async {
                        DateTime initialDate = DateTime.now();
                        final selectedDate = await showCustomDatePicker(
                          context,
                          false,
                          initialDate: initialDate,
                        );
                        if (selectedDate != null) {
                          controller.expirationDateInsuranceController.text =
                              DateFormat('MM-dd-yyyy').format(selectedDate);
                        }
                      },
                    ),
                  ),
                ],
              ),

              Divider(thickness: 2, color: AppColors.green00C951),
              10.verticalSpace,

              SectionTitleWithBadge(
                icon: AppAssets.iconsSurety.svg(),
                title: AppStrings.suretyBond,
                badgeText: AppStrings.optional,
                badgeColor: AppColors.green00C951,
              ),
              15.verticalSpace,

              AppText(
                text: AppStrings.bondCertificate,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              8.verticalSpace,
              Obx(() {
                return controller.bondImg.value.isNotEmpty
                    ? GestureDetector(
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'bond',
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.file(
                            File(controller.bondImg.value),
                            fit: BoxFit.cover,
                            height: 150,
                            width: double.infinity,
                          ),
                        ),
                      )
                    : UploadDocumentCard(
                        title: AppStrings.clickToUploadBondCertificate,
                        subtitle: AppStrings.licenseFileTypes,
                        onTap: () => controller.cameraHelper.openImagePicker(
                          fileType: 'bond',
                        ),
                      );
              }),

              12.verticalSpace,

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
                  if (controller.licenseValidation()) {
                    controller.uploadLicenseCall();
                  }
                  // Get.toNamed(Routes.PRO_CREATE_PAYMENT);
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
