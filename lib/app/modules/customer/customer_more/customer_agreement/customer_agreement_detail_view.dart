import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/util/exports.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_strings.dart';
import '../../../widgets/action_card_button.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import 'customer_agreement_screen /customer_digital_signature_widget.dart';
import 'customer_agreement_screen /customer_preview_agreement_widget.dart';

class CustomerAgreementDetailView extends GetView<CustomerAgreementController> {
  const CustomerAgreementDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.agreementDetail),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
                () => Row(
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
            ),
          ),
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
          Expanded(
            child: Obx(
                  () => controller.selectedIndex.value == 0
                  ? CustomerPreviewAgreementWidget()
                  : CustomerDigitalSignatureWidget(),
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 18, vertical: 20),
    );
  }
}
