import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_text.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/title_textfield_widget.dart';
import 'pro_bids_controller.dart';

class ProBidsView extends GetView<ProBidsController> {
  const ProBidsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.placeBid),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // posted by
            Container(
              width: Get.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.greenB9F8CF.withValues(alpha: .20),
                border: Border.all(color: AppColors.greenB9F8CF, width: 1),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text:
                        Get.parameters['job_title']?.capitalize ?? "Not update",
                    textSize: 20.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black0A0A0A,
                  ),
                  yHeight(10.spMin),
                  AppText(
                    text: "Posted by Sarah M",
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkGrey515D6C,
                  ),
                  yHeight(12.spMin),
                  AppText(
                    text:
                        "${AppStrings.suggestedBudget} ${Get.parameters['budget'] ?? "Not update"}",
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black0A0A0A,
                  ),
                ],
              ),
            ),
            //  Bid amount
            yHeight(20.spMin),
            CustomTitleTextfieldWidget(
              controller: controller.bidAmount,
              title: "Bid Amount (\$)",
              hintText: AppStrings.enterBidAmount,
              maxLength: 7,
            ),
            AppText(
              text: AppStrings.projectRequirement,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
            yHeight(15.spMin),
            CustomTitleTextfieldWidget(
              controller: controller.bidProposal,
              title: "Your Proposal",
              hintText: AppStrings.enterProposal,
              maxLength: 300,
              maxLines: 10,
            ),
            AppText(
              text: AppStrings.proposalIncrease,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
            yHeight(12.spMin),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    height: 43,
                    title: AppStrings.cancel,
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
                    title: AppStrings.submitBid,
                    onTap: () {
                      if (controller.addBidValidation()) {
                        if (Get.parameters['project_id'] != null) {
                          controller.addBidCall(Get.parameters['project_id']);
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
            yHeight(10.spMin),

            AppAssets.iconsSuccessBid.svg(),
            yHeight(5.spMin),
            Material(
              elevation: 1,
              shadowColor: AppColors.black,
              borderRadius: BorderRadius.circular(20),
              child: AppAssets.iconsRuleAndWarning.svg().paddingSymmetric(
                horizontal: 20,
              ),
            ),
            yHeight(10.spMin),
            Material(
              elevation: 1,
              shadowColor: AppColors.black,
              borderRadius: BorderRadius.circular(20),
              child: AppAssets.iconsPlateformFee.svg(height: 220)
                  .paddingSymmetric(
                horizontal: 20,
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 18, vertical: 20),
      ),
    );
  }
}
