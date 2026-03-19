import 'package:capturepro/app/common/constants.dart';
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
import 'package:capturepro/app/models/pro_agreement_list_model.dart';

class ProAgreementListingCard extends StatelessWidget {
  final Data? data;
  const ProAgreementListingCard({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: CommonMaterialCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppAssets.iconsFileText.svg(),
                xWidth(7.spMin),
                SectionTitleText(
                  text: data?.title?.capitalize ?? "",
                  size: 18.spMin,
                ),
                Spacer(),
                statusB(statusCode: data?.requestStatus),
              ],
            ),
            yHeight(10.spMin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: context.width * 0.08),
                dotSize,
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
                dotSize,
                xWidth(5.spMin),
                SectionTitleText(
                  text: "Create:",
                  size: 12.spMin,
                  color: AppColors.grey6A7282,
                ),
                xWidth(5.spMin),
                SectionTitleText(
                  text: formatDateSplash(data?.createdAt.toString() ?? ''),
                  size: 12.spMin,
                ),
              ],
            ),
            AppAssets.iconsLine.svg().paddingSymmetric(vertical: 12.h),
            // User data
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomCacheNetworkImage(
                  img:
                      "${Constants.profilePhotoPathUrl}/${data?.senderUser?.photo ?? ""}",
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
                              data?.senderUser?.fullName?.capitalize ?? "",
                          services: ' (Customer)',
                        ),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: userTextSpan(
                          titleTextSize: 14.spMin,
                          userName: "⭐ 4.6",
                          services: ' (89 reviews)',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            AppAssets.iconsViewSign.svg().paddingSymmetric(vertical: 15.h),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        (data?.providerSignature == null)
                            ? AppAssets.iconsUncheckedCircle.svg()
                            : AppAssets.iconsMilestoneCheck.svg(),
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
                  ),
                  xWidth(15),
                  Expanded(
                    child: Row(
                      children: [
                        (data?.customerSignature == null)
                            ? AppAssets.iconsUncheckedCircle.svg()
                            : AppAssets.iconsMilestoneCheck.svg(),
                        xWidth(10.w),
                        AppText(
                          text: 'User Signature',
                          textSize: 16,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkGrey515D6C,
                        ),
                      ],
                    ),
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

var dotSize = SizedBox(
  height: 10,
  child: Icon(Icons.circle, size: 5, color: AppColors.grey6A7282),
);
Widget statusB({int? statusCode}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: (statusCode == 0)
            ? AppColors.grey733E0A.withValues(alpha: .4)
            : AppColors.darkGreen008236.withValues(alpha: .4),
      ),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: (statusCode == 0)
          ? "Pending signature"
          : (statusCode == 1)
          ? "Active"
          : "Reject",
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: (statusCode == 0)
          ? AppColors.grey733E0A
          : AppColors.darkGreen008236,
    ),
  );
}
