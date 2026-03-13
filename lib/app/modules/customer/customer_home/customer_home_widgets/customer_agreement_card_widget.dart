import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_faq_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_payment_transaction_view.dart'
    hide SectionTitleText;
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerAgreementCardWidget extends StatelessWidget {
  const CustomerAgreementCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
                SectionTitleText(text: "Bathroom Remodel", size: 18.spMin),
                Spacer(),
                status(),
              ],
            ),
            yHeight(10.spMin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: context.width * 0.08),
                SizedBox(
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
                SectionTitleText(text: "\$876", size: 14.spMin),
              ],
            ),
            yHeight(10.spMin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: context.width * 0.08),
                SizedBox(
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
                SectionTitleText(text: "Kitchen Renovation", size: 12.spMin),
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
                  img: AppStrings.userNetworkImg,
                  shape: ImageShape.circle,
                  size: 50.w,
                ),
                xWidth(10.spMin),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: userTextSpan(
                          userName: "Sarah Johnson",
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
                        SectionTitleText(text: "2025-02-10", size: 14.spMin),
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
                        SectionTitleText(text: "2025-02-23", size: 14.spMin),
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
                    onTap: () => Get.toNamed(Routes.PRO_AGREEMENT),
                    child: AppAssets.iconsDetail.svg(),
                  ),
                ),
                Expanded(child: AppAssets.iconsDownloadpdf.svg()),
              ],
            ),
            yHeight(10.spMin),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppAssets.iconsMilestoneCheck.svg(),
                      xWidth(8.w),
                      AppText(
                        text: 'Your signature',
                        textSize: 16,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                    ],
                  ),
                  xWidth(32),
                  Row(
                    children: [
                      AppAssets.iconsUncheckedCircle.svg(),
                      xWidth(10.w),
                      AppText(
                        text: 'Pro Signature',
                        textSize: 16,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                    ],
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
