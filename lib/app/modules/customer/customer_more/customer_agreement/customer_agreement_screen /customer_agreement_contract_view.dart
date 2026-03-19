import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_screen%20/Customer_digital_signature_sheet.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
                          AppText(
                            text: 'Start Date *',
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            textSize: 16,
                          ),
                          yHeight(8),
                          CustomTextFieldWidget(
                            controller: controller.startDateController,
                            hintText: 'December 18th, 2025',
                            hintStyle: TextStyle(
                              color: AppColors.black0A0A0A,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          yHeight(16),
                          AppText(
                            text: 'Expected End Date *',
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            textSize: 16,
                          ),
                          yHeight(8),
                          CustomTextFieldWidget(
                            controller: controller.endDateController,
                            hintText: 'December 18th, 2025',
                            hintStyle: TextStyle(
                              color: AppColors.black0A0A0A,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                yHeight(16),

                // Payment Milestones Header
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
                        text: 'Add New Milestone',
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        textSize: 16,
                      ),
                    ],
                  ),
                ),

                // Payment Milestones List
                Obx(
                  () => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10,
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.paymentMilestones.length,
                      itemBuilder: (context, index) {
                        final milestone = controller.paymentMilestones[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: _buildMilestoneCard(
                            context: context,
                            controller: controller,
                            milestone: milestone,
                            index: index,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Add Payment Milestone Section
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
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            yHeight(16),
                            AppText(
                              text: 'What should be completed? *',
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              textSize: 14,
                            ),
                            yHeight(8),
                            CustomTextFieldWidget(
                              controller:
                                  controller.milestoneDescriptionController,
                              hintText:
                                  'e.g., Buying materials, Installing floor, Final inspection',
                              maxLines: 3,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            yHeight(16),
                            AppText(
                              text: 'Payment Amount *',
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              textSize: 14,
                            ),
                            yHeight(8),
                            CustomTextFieldWidget(
                              controller: controller.milestoneAmountController,
                              textAlign: TextAlign.start,
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                                signed: false,
                              ),
                              prefixIconPadding: const EdgeInsets.only(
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
                            // Validation Error Display
                            Obx(
                              () =>
                                  controller
                                      .milestoneValidationError
                                      .value
                                      .isNotEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: AppText(
                                        text: controller
                                            .milestoneValidationError
                                            .value,
                                        fontFamily:
                                            AppStrings.fontFamilyRocGrotesk,
                                        fontWeight: FontWeight.w400,
                                        textSize: 12,
                                        color: Colors.red,
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            yHeight(16),
                            // Remaining Balance Info
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: AppColors.blueEFF6FF,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.blueBEDBFF,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: 'Remaining to allocate:',
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    fontWeight: FontWeight.w400,
                                    textSize: 14,
                                  ),
                                  Obx(
                                    () => AppText(
                                      text: _withCurrency(
                                        controller.remainingAmount,
                                      ),
                                      fontFamily:
                                          AppStrings.fontFamilyRocGrotesk,
                                      fontWeight: FontWeight.w600,
                                      textSize: 14,
                                      color: AppColors.blue1E2939,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            yHeight(16),
                            Obx(
                              () => CustomButton(
                                width: double.infinity,
                                height: 48,
                                prefixWidget: controller.isAddingMilestone.value
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                AppColors.white,
                                              ),
                                        ),
                                      )
                                    : AppAssets.iconsAdd.svg(
                                        width: 24,
                                        height: 24,
                                      ),
                                title: 'Add Milestone',
                                textColor: AppColors.white,
                                backGroundColor: AppColors.black,
                                textSize: 16,
                                onTap: controller.isAddingMilestone.value
                                    ? null
                                    : controller.addPaymentMilestone,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                yHeight(16),

                // Total and Remaining Summary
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
                              Obx(
                                () => AppText(
                                  text: _withCurrency(
                                    controller.totalMilestoneAmount,
                                  ),
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w500,
                                  textSize: 18,
                                ),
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
                              Obx(
                                () => AppText(
                                  text: _withCurrency(
                                    controller.remainingAmount,
                                  ),
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w500,
                                  textSize: 18,
                                  color:
                                      double.tryParse(
                                            controller.remainingAmount,
                                          ) ==
                                          0
                                      ? AppColors.green0D542B
                                      : AppColors.black0A0A0A,
                                ),
                              ),
                            ],
                          ),
                          yHeight(16),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Obx(
                              () => AppText(
                                text:
                                    double.tryParse(
                                          controller.remainingAmount,
                                        ) ==
                                        0
                                    ? 'Perfect! All funds are allocated to milestones.'
                                    : 'You have ${_withCurrency(controller.remainingAmount)} remaining to allocate to milestones.',
                                lineHeight: 1.5,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w400,
                                textSize: 16,
                                color: AppColors.black0A0A0A,
                              ),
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
                            controller: controller.termsController,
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
                        onTap: () => Get.back(),
                      ),
                      yHeight(16),
                      CustomButton(
                        width: double.infinity,
                        height: 54,
                        title: 'Generate Agreement',
                        backGroundColor: AppColors.yellowFDC700,
                        onTap: () async {
                          // Validate before showing signature sheet
                          if (controller.paymentMilestones.isEmpty) {
                            Get.snackbar(
                              'Error',
                              'Please add at least one payment milestone',
                            );
                            return;
                          }

                          // Show signature sheet
                          await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (_) =>
                                const CustomerDigitalSignatureSheet(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                yHeight(24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build a milestone card for the list
  Widget _buildMilestoneCard({
    required BuildContext context,
    required CustomerAgreementController controller,
    required PaymentMilestone milestone,
    required int index,
  }) {
    return DottedBorder(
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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText(
                    text: controller.getMilestoneNumber(index),
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w600,
                    textSize: 16,
                    color: AppColors.black0A0A0A,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => controller.removeMilestone(index),
                    child: AppAssets.iconsCancel.svg(color: AppColors.black),
                  ),
                ],
              ),
              yHeight(12),
              AppText(
                text: 'Due upon completion of:',
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                textSize: 12,
                color: AppColors.grey6A7282,
              ),
              yHeight(4),
              AppText(
                text: milestone.description,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                textSize: 16,
              ),
              yHeight(12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: 'Payment Amount:',
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    textSize: 12,
                    color: AppColors.grey6A7282,
                  ),
                  AppText(
                    text: _withCurrency(milestone.amount),

                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w600,
                    textSize: 16,
                    color: AppColors.black0A0A0A,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _withCurrency(String amount) {
  if (amount.isEmpty) return '\$0.00';
  final value = double.tryParse(amount) ?? 0;
  return '\$${value.toStringAsFixed(2)}';
}
