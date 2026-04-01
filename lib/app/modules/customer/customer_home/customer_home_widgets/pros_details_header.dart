import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';
import '../../../widgets/custom_cache_network_image_widget.dart';

class ProsDetailHeader extends StatelessWidget {
  final CustomerHomeController? controller;
  const ProsDetailHeader({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomCacheNetworkImage(
          img:
              "${Constants.profilePhotoPathUrl}/${controller?.proBusinessDetailModel?.data?.photo!}",
          size: 62.w,
          shape: ImageShape.circle,
        ),
        xWidth(8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text:
                  controller
                      ?.proBusinessDetailModel
                      ?.data
                      ?.fullName!
                      .capitalize ??
                  "",
              textSize: 18.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            yHeight(5.h),
            Row(
              children: [
                AppAssets.iconsLocation.svg(width: 15, color: AppColors.black),
                xWidth(5.spMin),
                AppText(
                  text:
                      controller?.proBusinessDetailModel?.data?.location ?? '',
                  textSize: 16.spMin,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  color: AppColors.blue4A5565,
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 0),
                  child: AppText(
                    text: "⭐ 5",
                    textSize: 16.spMin,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    color: AppColors.black,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: AppText(
                    text: " (120 reviews)",
                    textSize: 16.spMin,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    color: AppColors.blue4A5565,
                  ),
                ),
                xWidth(12.spMin),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: AppAssets.iconsTrophy.svg(),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: AppText(
                    text: " 25 hire",
                    textSize: 16.spMin,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    color: AppColors.blue4A5565,
                  ),
                ),
              ],
            ),
          ],
        ),
        Spacer(),
        Column(
          children: [
            AppText(
              text: "\$90",
              textSize: 20.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            AppText(
              text: "Price",
              textSize: 12.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              color: AppColors.darkBlue,
            ),
          ],
        ),
      ],
    );
  }
}
