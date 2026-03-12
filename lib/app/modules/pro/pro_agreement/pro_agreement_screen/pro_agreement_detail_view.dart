import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../pro_agreement_controller.dart';
import 'preview_agreement_widget.dart';

class ProAgreementDetailView extends GetView<ProAgreementController> {
  const ProAgreementDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.agreementDetail),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text:
                  "Service Agreement - ${controller.proAgreementDetail?.data?.title?.capitalize ?? ""}",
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
            PreviewAgreementWidget(),
          ],
        ).paddingSymmetric(horizontal: 18, vertical: 20),
      ),
    );
  }
}
