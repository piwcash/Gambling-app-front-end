import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/common_signature.dart';

class CustomerPreviewAgreementWidget
    extends GetView<CustomerAgreementController> {
  const CustomerPreviewAgreementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomerAgreementController>(
      builder: (controller) => SingleChildScrollView(
        child: Column(
          children: [
            _agreementCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _serviceAgreementHeader(controller),
                  yHeight(10.h),
                  _serviceAgreement(controller),
                ],
              ),
            ).paddingOnly(bottom: 10),
            _agreementCard(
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
                    text: _orPlaceholder(controller.agreementCustomerName),
                  ),
                  partiesSubText(
                    icon: AppAssets.iconsEmail.svg(),
                    text: _orPlaceholder(controller.agreementCustomerEmail),
                  ),
                  partiesSubText(
                    icon: AppAssets.iconsLocation.svg(),
                    text: _orPlaceholder(controller.agreementCustomerLocation),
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
                    text: _orPlaceholder(controller.agreementProviderName),
                  ),
                  partiesSubText(
                    icon: AppAssets.iconsEmail.svg(),
                    text: _orPlaceholder(controller.agreementProviderEmail),
                  ),
                ],
              ),
            ).paddingOnly(bottom: 15),
            _agreementCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle(AppStrings.scopeOfWork),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.projectTitle,
                    subtitle: _orPlaceholder(
                      controller.agreementTitle.capitalize,
                    ),
                  ),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.category,
                    subtitle: _combineCategory(
                      controller.agreementCategory,
                      controller.agreementSubcategory,
                    ),
                  ),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.location,
                    subtitle: _orPlaceholder(controller.agreementLocation),
                  ),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.description,
                    subtitle: _orPlaceholder(controller.agreementDescription),
                  ),
                ],
              ),
            ).paddingOnly(bottom: 15),
            _agreementCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle(AppStrings.projectTimeLine),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.starDate,
                    subtitle: _orPlaceholder(controller.agreementStartDate),
                  ),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.completionDate,
                    subtitle: _orPlaceholder(controller.agreementEndDate),
                  ),
                  yHeight(20.h),
                  scopeOfWorkSub(
                    title: AppStrings.location,
                    subtitle: _orPlaceholder(controller.agreementLocation),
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
            ).paddingOnly(bottom: 15),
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
                      _sectionTitle("3. Payment Terms"),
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
                            text: _withCurrency(
                              "\$${double.parse(controller.agreementsAmount.toString()).toStringAsFixed(0)}",
                            ),
                            textSize: 24.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blue101828,
                          ),
                        ],
                      ),
                      yHeight(20.h),
                      scopeOfWorkSub(
                        title: "Terms & Conditions",
                        subtitle: _orPlaceholder(controller.agreementTerms),
                      ),
                      yHeight(10.h),
                      if (controller
                              .customerAgreementDetail
                              ?.data
                              ?.milestones
                              ?.isNotEmpty ??
                          true)
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount:
                              controller
                                  .customerAgreementDetail
                                  ?.data
                                  ?.milestones
                                  ?.length ??
                              0,
                          itemBuilder: (context, index) {
                            var mileData = controller
                                .customerAgreementDetail
                                ?.data
                                ?.milestones![index];
                            return Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.greenB9F8CF,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        AppText(
                                          text: "Milestone ${index + 1}",
                                          textSize: 16.spMin,
                                          fontFamily:
                                              AppStrings.fontFamilyRocGrotesk,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.black4556C,
                                        ),
                                        AppText(
                                          text:
                                              "\$${double.parse(mileData?.amount ?? "").toStringAsFixed(0)}",
                                          textSize: 18.spMin,
                                          fontFamily:
                                              AppStrings.fontFamilyRocGrotesk,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.green00A63E,
                                        ),
                                      ],
                                    ),
                                    AppText(
                                      text: "Due upon completion of:",
                                      textSize: 16.spMin,
                                      fontFamily:
                                          AppStrings.fontFamilyRocGrotesk,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.black4556C,
                                    ).paddingSymmetric(
                                      vertical: 10.h,
                                      horizontal: 10.w,
                                    ),
                                    AppText(
                                      text:
                                          mileData
                                              ?.milestoneDescription
                                              ?.capitalize ??
                                          "",
                                      textSize: 16.spMin,
                                      fontFamily:
                                          AppStrings.fontFamilyRocGrotesk,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black,
                                    ).paddingOnly(bottom: 8.h, left: 10.w),
                                  ],
                                ),
                              ),
                            ).paddingSymmetric(vertical: 5.w);
                          },
                        ),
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
                        text: AppStrings.signatureDescription,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                      yHeight(15.h),
                      SignatureCard(
                        title: AppStrings.customerSignature,
                        signedDate: _orPlaceholder(
                          controller
                                  .activeGeneratedAgreement
                                  ?.customerSignedOn ??
                              controller
                                  .customerAgreementDetail
                                  ?.data
                                  ?.customerSignedOn,
                        ),
                        signature: _orPlaceholder(
                          controller
                                  .activeGeneratedAgreement
                                  ?.customerSignature ??
                              controller
                                  .customerAgreementDetail
                                  ?.data
                                  ?.customerSignature,
                        ),
                      ),
                      yHeight(15.h),
                      SignatureCard(
                        title: AppStrings.professionalSignature,
                        signedDate: _orPlaceholder(
                          controller
                                  .activeGeneratedAgreement
                                  ?.providerSignedOn ??
                              controller
                                  .customerAgreementDetail
                                  ?.data
                                  ?.providerSignedOn,
                        ),
                        signature: _orPlaceholder(
                          controller
                                  .activeGeneratedAgreement
                                  ?.providerSignature ??
                              controller
                                  .customerAgreementDetail
                                  ?.data
                                  ?.providerSignature,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ).paddingOnly(bottom: 15),
            CustomButton(
              title: AppStrings.changeOrder,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              textSize: 18.spMin,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _agreementCard({required Widget child}) {
  return Material(
    borderRadius: BorderRadius.circular(15),
    elevation: 1,
    child: Container(
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.whiteE9ECED, width: 1),
      ),
      child: Padding(padding: const EdgeInsets.all(15), child: child),
    ),
  );
}

Widget _sectionTitle(String title) {
  return AppText(
    text: title,
    textSize: 20.spMin,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    fontWeight: FontWeight.w500,
    color: AppColors.blue101828,
  );
}

Widget _serviceAgreementHeader(CustomerAgreementController controller) {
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
      _signatureStatus(controller.signatureStatusText),
    ],
  );
}

Widget _signatureStatus(String text) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: AppColors.yellowD08700.withValues(alpha: .07),
      border: Border.all(color: AppColors.yellowD08700),
    ),
    padding: const EdgeInsets.all(5),
    child: AppText(
      text: text,
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.grey733E0A,
    ),
  );
}

Widget _serviceAgreement(CustomerAgreementController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text:
            "Agreement ID: ${controller.agreementIdLabel.length >= 9 ? controller.agreementIdLabel.substring(0, 9) : controller.agreementIdLabel}",
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
      yHeight(10.spMin),
      AppText(
        text: "Created: ${dateFormatSlash(controller.agreementCreatedAt)}",
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.blue4A5565,
      ),
    ],
  );
}

Widget partiesSubText({required Widget icon, required String text}) {
  return Row(
    children: [
      icon,
      xWidth(8.w),
      Expanded(
        child: AppText(
          text: text,
          textSize: 16.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
          color: AppColors.blue101828,
        ),
      ),
    ],
  ).paddingSymmetric(vertical: 8);
}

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

String _orPlaceholder(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Not available";
  }
  return value;
}

String _withCurrency(String amount) {
  if (amount.isEmpty) {
    return "\$0";
  }
  return amount.startsWith("\$") ? amount : "\$$amount";
}

String _combineCategory(String category, String subcategory) {
  if (category.isEmpty && subcategory.isEmpty) {
    return "Not available";
  }
  if (subcategory.isEmpty) {
    return category;
  }
  if (category.isEmpty) {
    return subcategory;
  }
  return "$category • $subcategory";
}
