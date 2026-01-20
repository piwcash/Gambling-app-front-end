import 'package:capturepro/app/modules/pro/pro_agreement/pro_agreement_widget/digital_signature_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/util/exports.dart';
import '../../widgets/action_card_button.dart';
import '../../widgets/app_text.dart';
import '../../widgets/common_back_app_bar.dart';
import 'pro_agreement_controller.dart';
import 'pro_agreement_widget/preview_agreement_widget.dart';

class ProAgreementView extends GetView<ProAgreementController> {
  const ProAgreementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.agreementDetail),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tab bar
          Obx(() {
            return Row(
              children: [
                ActionCardButton(
                  title: AppStrings.previewAgreement,
                  isSelected: controller.selectedIndex.value == 0,
                  onTap: () => controller.changeIndex(0),
                ),
                xWidth(5),
                ActionCardButton(
                  title: AppStrings.digitalSignature,
                  isSelected: controller.selectedIndex.value == 1,
                  onTap: () => controller.changeIndex(1),
                ),
              ],
            );
          }),
          yHeight(20.spMin),
          AppText(
            text: "Service Agreement - Bathroom Remodel",
            textSize: 18.spMin,
            fontFamily: AppStrings.fontFamilySFPro,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          yHeight(7.spMin),
          AppText(
            text: AppStrings.reviewAgreement,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilySFPro,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGrey515D6C,
          ),
          yHeight(15.h),
          // Tab view
          Obx(() {
            if (controller.selectedIndex.value == 0) {
              return Expanded(child: PreviewAgreementWidget());
            } else {
              return Expanded(child: DigitalSignatureWidget());
            }
          }),
        ],
      ).paddingSymmetric(horizontal: 18, vertical: 20),
    );
  }
}
