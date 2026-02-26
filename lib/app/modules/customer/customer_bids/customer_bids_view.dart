import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_bids_controller.dart';

class CustomerBidsView extends GetView<CustomerBidsController> {
  const CustomerBidsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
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
            yHeight(10.h),
            AppText(
              text: "Received Bids",
              textSize: 20.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
            ).marginSymmetric(horizontal: 18),

            // Received Bids card
            for (var i = 0; i < 2; i++)
              CommonMaterialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomCacheNetworkImage(
                          img: AppStrings.userNetworkImg,
                          shape: ImageShape.circle,
                          size: 50.w,
                        ),
                        xWidth(10.spMin),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: "Sarah Johnson",
                              textSize: 20.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w700,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppAssets.iconsShineStar.png(width: 15),
                                xWidth(5.spMin),
                                RichText(
                                  text: TextSpan(
                                    children: userTextSpan(
                                      userName: "4.6",
                                      services: ' (89 reviews)',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            yHeight(5.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 10,
                                  child: Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: AppColors.grey6A7282,
                                  ),
                                ),
                                xWidth(5.spMin),
                                AppText(
                                  text: "Bathroom Remodel",
                                  textSize: 14.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey6A7282,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        Column(
                          children: [
                            AppText(
                              text: AppStrings.offeredPrices,
                              textSize: 12.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w400,
                              color: AppColors.yellowA65F00,
                            ),
                            yHeight(8.spMin),
                            AppText(
                              text: "\$7,500",
                              textSize: 24.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ],
                    ),
                    yHeight(15.h),
                    AppText(
                      text: AppStrings.licenceContractor,
                      textSize: 13.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blue4A5565,
                    ),
                    yHeight(15.h),
                    Row(
                      children: [
                        Expanded(child: AppAssets.iconsChatBid.svg()),
                        xWidth(10.w),
                        Expanded(child: AppAssets.iconsAccept.svg()),
                      ],
                    ),
                  ],
                ),
              ).paddingSymmetric(horizontal: 18, vertical: 10),
          ],
        ),
      ),
    );
  }
}

List<TextSpan> userTextSpan({
  String? userName,
  String? services,
  double? titleTextSize,
  double? subTitleTextSize,
}) {
  return [
    TextSpan(
      text: userName,
      style: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: titleTextSize ?? 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
    TextSpan(
      text: services,
      style: TextStyle(
        color: AppColors.grey6A7282,
        fontWeight: FontWeight.w400,
        fontSize: subTitleTextSize ?? 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}
