import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/customer_agreement_card_widget.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/recent_agreement_view_tile.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/app_assets.dart';
import '../../../pro/pro_setting/pro_setting_screen/pro_faq_view.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import 'customer_agreement_controller.dart';

class CustomerAgreementView extends GetView<CustomerAgreementController> {
  const CustomerAgreementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyF9FAFB,
      body: SafeArea(
        top: false,
        child: GetBuilder<CustomerAgreementController>(
          builder: (controller) => Column(
            children: [
              CommonBackAppBar(
                title: AppStrings.agreement,
                backgroundColor: AppColors.greyF9FAFB,
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => controller.customerAcceptBidCall(
                    flow: AgreementEntryFlow.menu,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CustomTextFieldWidget(
                            hintText: AppStrings.whatDoYouNeedHelp,
                            prefixIcon: AppAssets.iconsMagnifyingGlass.svg(),
                            padding: EdgeInsets.zero,
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: 'Ready to Generate Agreement',
                                textSize: 14,
                              ),
                              Spacer(),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.blue1447E633.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColors.blue1447E633,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    8,
                                    4,
                                    9,
                                    4,
                                  ),
                                  child: AppText(
                                    text:
                                        '${controller.customerAcceptBidModel?.data?.acceptedBids?.length ?? 0} Accepted Bids',
                                    textSize: 12,
                                    color: AppColors.blue1447E6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Horizontal ListView for agreements
                        if (controller
                                .customerAcceptBidModel
                                ?.data
                                ?.acceptedBids
                                ?.isEmpty ??
                            true) ...{
                          SizedBox(
                            width: context.width,
                            height: context.height * 0.170.h,
                            child: Center(
                              child: AppText(
                                text: "No request agreement",
                                textSize: 14.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w400,
                                color: AppColors.grey6A7282,
                              ),
                            ),
                          ),
                        } else ...{
                          SizedBox(
                            width: context.width,
                            height: context.height * 0.170.h,
                            child: ListView.separated(
                              itemCount:
                                  controller
                                      .customerAcceptBidModel
                                      ?.data
                                      ?.acceptedBids
                                      ?.length ??
                                  0,
                              shrinkWrap: true,
                              physics: BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 13.w),
                              itemBuilder: (context, index) {
                                var data = controller
                                    .customerAcceptBidModel
                                    ?.data
                                    ?.acceptedBids?[index];

                                return RecentAgreementViewTile(data: data);
                              },
                              separatorBuilder: (context, index) {
                                return xWidth(10.w);
                              },
                            ),
                          ),
                        },
                        yHeight(20.w),

                        // Transaction History Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 13.w,
                                vertical: 10,
                              ),
                              child: SectionTitleText(
                                text: AppStrings.allAgreement,
                                size: 20.spMin,
                              ),
                            ),
                            if (controller
                                    .customerAcceptBidModel
                                    ?.data
                                    ?.allAgreements
                                    ?.isEmpty ??
                                true) ...{
                              Center(
                                child: AppText(
                                  text: "No request agreement",
                                  textSize: 14.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey6A7282,
                                ),
                              ).paddingSymmetric(
                                vertical: context.height * .15,
                              ),
                            } else ...{
                              // History listing
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.symmetric(horizontal: 13.w),
                                itemCount:
                                    controller
                                        .customerAcceptBidModel
                                        ?.data
                                        ?.allAgreements
                                        ?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  var agreementdata = controller
                                      .customerAcceptBidModel
                                      ?.data
                                      ?.allAgreements?[index];
                                  return CustomerAgreementCardWidget(
                                    agreementData: agreementdata,
                                  );
                                },
                              ),
                            },
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
