import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../common/util/exports.dart';
import '../customer_agreement_controller.dart';

class CustomerAgreementContractView
    extends GetView<CustomerAgreementController> {
  const CustomerAgreementContractView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomerAgreementController>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColors.greyF9FAFB,
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
              CommonBackAppBar(
                title: 'Agreements & Contracts',
                backgroundColor: AppColors.white,
              ),
              yHeight(10.spMin),

              // Header Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Customize Agreement Terms',
                      fontFamily: AppStrings.fontFamilySFPro,
                      fontWeight: FontWeight.w600,
                      textSize: 18,
                    ),
                    yHeight(5),
                    AppText(
                      text:
                          'Adjust dates, payment milestones, and add specific terms for this project',
                      fontFamily: AppStrings.fontFamilySFPro,
                      fontWeight: FontWeight.w400,
                      textSize: 14,
                      color: AppColors.grey6A7282,
                    ),
                  ],
                ),
              ),

              yHeight(16),

              // Project Timeline Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.pinkFCF9FA,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.greyE5E7EB, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: 'Project Timeline',
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          textSize: 18,
                        ),
                        yHeight(16),
                        CustomTitleTextfieldWidget(
                          controller: controller.startDateController,
                          title: 'Start Date *',
                          hintText: AppStrings.mmddyyyy,
                          readOnly: true,
                          onTapOnTextfield: () async {
                            FocusScope.of(context).unfocus();
                            final selectedDate = await showCustomDatePicker(
                              context,
                              false,
                              initialDate: DateTime.now(),
                            );
                            if (selectedDate != null) {
                              controller.startDateController.text = DateFormat(
                                'MM-dd-yyyy',
                              ).format(selectedDate);
                            }
                          },
                        ),
                        yHeight(1),
                        CustomTitleTextfieldWidget(
                          controller: controller.endDateController,
                          title: 'Expected End Date *',
                          hintText: AppStrings.mmddyyyy,
                          readOnly: true,
                          onTapOnTextfield: () async {
                            FocusScope.of(context).unfocus();
                            final selectedDate = await showCustomDatePicker(
                              context,
                              false,
                              initialDate: DateTime.now(),
                            );
                            if (selectedDate != null) {
                              controller.endDateController.text = DateFormat(
                                'MM-dd-yyyy',
                              ).format(selectedDate);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              yHeight(16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          text: 'Payment Milestones',
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          textSize: 20,
                        ),
                        AppText(
                          text: _withCurrency(controller.agreementAmount),
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          textSize: 20,
                        ),
                      ],
                    ),
                    yHeight(8),
                    AppText(
                      text:
                          'Define payment stages with "due upon \ncompletion of ..." for each milestone',
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      textSize: 16,
                      color: AppColors.grey6A7282,
                    ),
                    yHeight(8),
                    AppText(
                      text: 'Add Payment Milestone',
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      textSize: 18,
                    ),
                  ],
                ),
              ),

              yHeight(16),

              // Payment Milestones Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    dashPattern: const [8, 8],
                    strokeWidth: 2,
                    color: AppColors.greyD1D5DC,
                    radius: const Radius.circular(10),
                  ),

                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(color: AppColors.pinkFCF9FA),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Add Payment Milestone Container
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.pinkFCF9FA,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      AppText(
                                        text: 'Due upon completion of...',
                                        fontFamily:
                                            AppStrings.fontFamilyRocGrotesk,
                                        fontWeight: FontWeight.w500,
                                        textSize: 16,
                                        color: AppColors.grey6A7282,
                                      ),
                                      Spacer(),
                                      AppAssets.iconsCancel.svg(
                                        color: AppColors.black,
                                      ),
                                    ],
                                  ),
                                  yHeight(8),
                                  CustomTextFieldWidget(
                                    hintText:
                                        'e.g., Buying materials, Installing floor, Final inspection',
                                    maxLines: 3,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  yHeight(16),
                                  AppText(
                                    text: 'Payment Amount',
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w500,
                                    textSize: 16,
                                  ),
                                  yHeight(8),
                                  CustomTextFieldWidget(
                                    textAlign: TextAlign.start,
                                    prefixIconPadding: EdgeInsets.only(
                                      left: 12,
                                      right: 3,
                                    ),
                                    prefixIcon: AppAssets.iconsDollarSign.svg(
                                      width: 24,
                                      height: 24,
                                      color: AppColors.grey6A7282,
                                    ),
                                    hintText: '0.00',
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              yHeight(10.h),
              // Payment Milestones Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    dashPattern: const [8, 8],
                    strokeWidth: 2,
                    color: AppColors.greyD1D5DC,
                    radius: const Radius.circular(10),
                  ),

                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(color: AppColors.pinkFCF9FA),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Add Payment Milestone Container
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.pinkFCF9FA,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: 'Add Payment Milestone',
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w500,
                                    textSize: 18,
                                  ),
                                  yHeight(12),
                                  AppText(
                                    text: 'Due upon completion of...',
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w500,
                                    textSize: 16,
                                    color: AppColors.grey6A7282,
                                  ),
                                  yHeight(8),
                                  CustomTextFieldWidget(
                                    hintText:
                                        'e.g., Buying materials, Installing floor, Final inspection',
                                    maxLines: 3,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  yHeight(16),
                                  AppText(
                                    text: 'Payment Amount',
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w500,
                                    textSize: 16,
                                  ),
                                  yHeight(8),
                                  CustomTextFieldWidget(
                                    textAlign: TextAlign.start,
                                    prefixIconPadding: EdgeInsets.only(
                                      left: 12,
                                      right: 3,
                                    ),
                                    prefixIcon: AppAssets.iconsDollarSign.svg(
                                      width: 24,
                                      height: 24,
                                      color: AppColors.grey6A7282,
                                    ),
                                    hintText: '0.00',
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  yHeight(16),

                                  // Add Milestone Button
                                  CustomButton(
                                    width: double.infinity,
                                    height: 48,
                                    prefixWidget: AppAssets.iconsAdd.svg(
                                      width: 24,
                                      height: 24,
                                    ),
                                    title: 'Add Milestone',
                                    textColor: AppColors.white,
                                    backGroundColor: AppColors.black,
                                    textSize: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              yHeight(16),

              // Total and Remaining
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.blueEFF6FF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.blueBEDBFF, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: 'Total Milestone Payments:',
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              textSize: 18,
                            ),
                            AppText(
                              text: '\$0',
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              textSize: 18,
                            ),
                          ],
                        ),
                        yHeight(16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: 'Remaining:',
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              textSize: 16,
                            ),
                            AppText(
                              text: _withCurrency(controller.agreementAmount),
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              textSize: 18,
                            ),
                          ],
                        ),
                        yHeight(16),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: AppText(
                            text:
                                'You have ${_withCurrency(controller.agreementAmount)} remaining to allocate to \nmilestones.',
                            lineHeight: 1.5,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            textSize: 16,
                            color: AppColors.black0A0A0A,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              yHeight(16),

              // Additional Terms Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.pinkFCF9FA,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.greyE5E7EB, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: 'Additional Terms (Optional)',
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          textSize: 18,
                        ),
                        yHeight(24),
                        AppText(
                          text: 'Custom Terms & Conditions',
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          textSize: 16,
                        ),
                        yHeight(11),
                        CustomTextFieldWidget(
                          hintText:
                              'Add any specific terms, requirements, or conditions for this project...',
                          maxLines: 4,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              yHeight(16),

              // Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    CustomButton(
                      width: double.infinity,
                      height: 54,
                      title: 'Cancel',
                      backGroundColor: AppColors.transparent,
                      borderColor: AppColors.greyD1D5DC,
                    ),
                    yHeight(16),
                    CustomButton(
                      width: double.infinity,
                      height: 54,
                      title: 'Generate Agreement',
                      backGroundColor: AppColors.yellowFDC700,
                      onTap: controller.generateAgreementForSelectedBid,
                    ),
                  ],
                ),
              ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _withCurrency(String amount) {
  if (amount.isEmpty) {
    return "\$0";
  }

  return amount.startsWith("\$") ? amount : "\$$amount";
}
