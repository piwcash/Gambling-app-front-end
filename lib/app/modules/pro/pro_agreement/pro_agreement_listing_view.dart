import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/pro/pro_agreement/pro_agreement_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../customer/widgets/customer_dashboard_header.dart';
import '../../widgets/pro_agreement_listing_card.dart';

class ProAgreementListingView extends GetView<ProAgreementController> {
  const ProAgreementListingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: GetBuilder<ProAgreementController>(
        init: ProAgreementController(),
        builder: (controller) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                color: AppColors.greyF9FAFB,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20.r),
                ),
              ),
              child: CustomerDashboardHeader(),
            ),
            AppText(
              text: AppStrings.allAgreement,
              textSize: 20.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ).paddingSymmetric(horizontal: 18, vertical: 10),
            if (controller.proAgreementListModel?.data?.isEmpty ?? true) ...{
              Expanded(
                child: Center(
                  child: AppText(
                    text: "No agreement found",
                    textSize: 14.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),
                ),
              ),
            } else ...{
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.agreementListCall,
                  child: ListView.builder(
                    itemCount:
                        controller.proAgreementListModel?.data?.length ?? 0,
                    padding: EdgeInsets.zero,
                    physics: const AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var data = controller.proAgreementListModel?.data?[index];
                      return GestureDetector(
                        onTap: () => controller.agreementDetailCall(
                          id: data?.id.toString(),
                        ),
                        child: ProAgreementListingCard(data: data),
                      );
                    },
                  ).paddingSymmetric(horizontal: 15),
                ),
              ),
            },
          ],
        ),
      ),
    );
  }
}
