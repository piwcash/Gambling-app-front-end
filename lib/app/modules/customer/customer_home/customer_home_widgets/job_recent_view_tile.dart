import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/recent_job_model.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobRecentViewTile extends StatelessWidget {
  const JobRecentViewTile({super.key, required RecentJobData recentJob});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width * 0.86,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CommonPaddingContainer(
                padding: EdgeInsets.all(15.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomCacheNetworkImage(
                      img: AppStrings.userNetworkImg,
                      size: 55.w,
                      shape: ImageShape.circle,
                    ),
                    xWidth(10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: "DivineThyme Cleaning",
                          textSize: 18.spMin,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                        ),
                        yHeight(5.spMin),
                        Row(
                          children: [
                            AppAssets.iconsLocation.svg(
                              width: 15,
                              color: AppColors.black,
                            ),
                            xWidth(5.spMin),
                            AppText(
                              text: "Serves Shippenville, PA",
                              textSize: 16.spMin,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              color: AppColors.blue4A5565,
                            ),
                          ],
                        ),
                        yHeight(2.spMin),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppAssets.iconsShineStar.png(width: 18),
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: AppText(
                                text: " 5",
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
                            xWidth(17.spMin),
                            AppAssets.iconsTrophy.svg(),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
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
                  ],
                ),
              ),
              Positioned(right: 5, top: 5, child: Icon(Icons.close, size: 15)),
            ],
          ),
          Divider(height: 1,
            thickness: 1,
            color: AppColors.greyD1D5DC,
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Get.toNamed(Routes.CUSTOMER_PROS_DETAIL),
                  child: AppAssets.iconsViewProfile.svg(),
                ),
              ),
              Expanded(child: AppAssets.iconsContactPros.svg()),
            ],
          ),
        ],
      ),
    );
  }
}
