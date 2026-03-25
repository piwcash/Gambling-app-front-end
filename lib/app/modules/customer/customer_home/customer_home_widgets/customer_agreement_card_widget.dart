import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_faq_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_payment_transaction_view.dart'
    hide SectionTitleText;
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/constants.dart';
import '../../../../models/customer_accept_bid_model.dart';
import '../../customer_more/customer_agreement/customer_agreement_controller.dart';

class CustomerAgreementCardWidget extends StatelessWidget {
  final AllAgreements? agreementData;

  const CustomerAgreementCardWidget({super.key, required this.agreementData});

  // Keep these separate because the API fields will be different.
  bool get _isYourSignatureActive {
    // Example:
    // return agreementData?.isCustomerSigned == true;
    return agreementData?.customerSignature != null &&
        agreementData?.customerSignature != false;
  }

  bool get _isProSignatureActive {
    // Example:
    // return agreementData?.isProSigned == true;
    return agreementData?.providerSignature != null &&
        agreementData?.providerSignature != false;
  }

  Widget _signatureOption({
    required bool isActive,
    required String label,
    double gap = 10,
  }) {
    return Row(
      children: [
        (isActive
                ? AppAssets.iconsMilestoneCheck
                : AppAssets.iconsUncheckedCircle)
            .svg(),
        xWidth(gap.w),
        AppText(
          text: label,
          textSize: 16,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          color: isActive
              ? AppColors.darkGrey515D6C
              : AppColors.darkGrey515D6C.withValues(alpha: 0.6),
        ),
      ],
    );
  }

  Widget status() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: (agreementData?.requestStatus == 0)
            ? AppColors.grey733E0A.withValues(alpha: .07)
            : AppColors.darkGreen008236.withValues(alpha: .07),
        border: Border.all(
          color: (agreementData?.requestStatus == 0)
              ? AppColors.grey733E0A.withValues(alpha: .07)
              : AppColors.darkGreen008236.withValues(alpha: .07),
        ),
      ),
      padding: const EdgeInsets.all(5),
      child: AppText(
        text: agreementData?.requestStatus == 0
            ? "Pending signature"
            : agreementData?.requestStatus == 1
            ? "Active"
            : "Reject",
        textSize: 12.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: (agreementData?.requestStatus == 0)
            ? AppColors.grey733E0A
            : AppColors.darkGreen008236,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isYourActive = _isYourSignatureActive;
    final isProActive = _isProSignatureActive;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: CommonMaterialCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppAssets.iconsFileText.svg(),
                xWidth(7.spMin),
                SectionTitleText(
                  text: agreementData?.title?.capitalize ?? "",
                  size: 18.spMin,
                ),
                const Spacer(),
                status(),
              ],
            ),
            yHeight(10.spMin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: context.width * 0.08),
                const SizedBox(
                  height: 10,
                  child: Icon(
                    Icons.circle,
                    size: 5,
                    color: AppColors.grey6A7282,
                  ),
                ),
                xWidth(5.spMin),
                SectionTitleText(
                  text: "Agreed Amount:",
                  size: 14.spMin,
                  color: AppColors.grey6A7282,
                ),
                xWidth(5.spMin),
                SectionTitleText(
                  text: double.parse(
                    agreementData?.totalAmount ?? "",
                  ).toStringAsFixed(0),
                  size: 14.spMin,
                ),
              ],
            ),
            yHeight(10.spMin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: context.width * 0.08),
                const SizedBox(
                  height: 10,
                  child: Icon(
                    Icons.circle,
                    size: 5,
                    color: AppColors.grey6A7282,
                  ),
                ),
                xWidth(5.spMin),
                SectionTitleText(
                  text: "Category:",
                  size: 12.spMin,
                  color: AppColors.grey6A7282,
                ),
                xWidth(5.spMin),
                SectionTitleText(
                  text: agreementData?.category?.capitalize ?? "",
                  size: 12.spMin,
                ),
              ],
            ),
            yHeight(5.w),
            AppAssets.iconsLine.svg(),
            yHeight(5.w),

            // User data
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomCacheNetworkImage(
                  img:
                      "${Constants.profilePhotoPathUrl}/${agreementData?.receiverUser?.photo ?? ""}",
                  shape: ImageShape.circle,
                  size: 45.w,
                ),
                xWidth(10.spMin),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: userTextSpan(
                          userName:
                              agreementData?.providerName?.capitalize ?? "",
                          services: ' (Customer)',
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppAssets.iconsShineStar.png(width: 15),
                        RichText(
                          text: TextSpan(
                            children: userTextSpan(
                              titleTextSize: 14.spMin,
                              userName: "4.6",
                              services: ' (89 reviews)',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            yHeight(20.spMin),
            Row(
              children: [
                Row(
                  children: [
                    AppAssets.iconsCalender2.svg(),
                    xWidth(20.spMin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitleText(
                          text: "Payment Date",
                          size: 10.spMin,
                          color: AppColors.darkGrey515D6C,
                        ),
                        yHeight(5.spMin),
                        SectionTitleText(
                          text: "No payment date",
                          size: 14.spMin,
                        ),
                      ],
                    ),
                  ],
                ),
                xWidth(35.spMin),
                Row(
                  children: [
                    AppAssets.iconsCalender2.svg(),
                    xWidth(20.spMin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitleText(
                          text: "Release Date",
                          size: 10.spMin,
                          color: AppColors.darkGrey515D6C,
                        ),
                        yHeight(5.spMin),
                        SectionTitleText(
                          text: "No release date",
                          size: 14.spMin,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            yHeight(20.spMin),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final controller =
                          Get.find<CustomerAgreementController>();
                      controller.customerAgreementDetailCall(
                        id: agreementData?.id.toString(),
                      );
                    },
                    child: AppAssets.iconsDetail.svg(),
                  ),
                ),
                Expanded(child: AppAssets.iconsDownloadpdf.svg()),
              ],
            ),

            // Signatures (separate API flags)
            yHeight(10.spMin),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _signatureOption(
                    isActive: isYourActive,
                    label: 'Your signature',
                    gap: 8,
                  ),
                  xWidth(32),
                  _signatureOption(
                    isActive: isProActive,
                    label: 'Pro Signature',
                    gap: 10,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
