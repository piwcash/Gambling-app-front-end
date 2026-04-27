import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityPostDetailVie extends StatelessWidget {
  const CommunityPostDetailVie({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.communityDetail),
      body: GetBuilder<CommunityController>(
        builder: (controller) => Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.greyE5E7EB),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                    color: Colors.black.withValues(alpha: .1),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(14, 14, 14, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    userImages(
                      image:
                          controller
                              .communityPostDetailModel
                              ?.data
                              ?.user
                              ?.photo ??
                          "",
                    ),
                    xWidth(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              AppText(
                                text:
                                    controller
                                        .communityPostDetailModel
                                        ?.data
                                        ?.user
                                        ?.fullName!
                                        .capitalize ??
                                    "",
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ),
                              xWidth(1.w),

                              Icon(
                                Icons.verified,
                                size: 18,
                                color: Colors.teal,
                              ),
                            ],
                          ),
                          yHeight(4.h),
                          AppText(
                            text:
                                controller
                                    .communityPostDetailModel
                                    ?.data
                                    ?.category!
                                    .capitalize ??
                                "",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey6A7282,
                          ),
                          yHeight(8.h),
                          Wrap(
                            spacing: 14,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _ratingRow(),
                              _locationRow(
                                location:
                                    controller
                                        .communityPostDetailModel
                                        ?.data
                                        ?.user
                                        ?.location ??
                                    "Not update",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            yHeight(10.h),
            Material(
              borderRadius: BorderRadius.circular(15),
              elevation: 0.5,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.whiteE9ECED, width: 0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text:
                                controller
                                    .communityPostDetailModel
                                    ?.data
                                    ?.title ??
                                "",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blue101828,
                          ),
                        ],
                      ),
                      CustomCacheNetworkImage(
                        width: context.width,
                        height: 140.h,
                        fit: BoxFit.cover,
                        img:
                            "${Constants.profileDocumentPathUrl}/${controller.communityPostDetailModel?.data?.files?.first.file}",
                      ).paddingSymmetric(vertical: 10.h),
                      AppText(
                        text:
                            "Amount \$${controller.communityPostDetailModel?.data?.amount ?? 0}",
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      yHeight(5.h),
                      AppText(
                        text:
                            "Completed in ${completeAt(controller.communityPostDetailModel?.data?.completeAt ?? "")}",
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue4A5565,
                      ),
                      yHeight(25.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomButton(
                              height: 40,
                              title: AppStrings.contactPro,
                              backGroundColor: AppColors.yellowFDC700,
                              borderRadius: 12,
                              borderWidth: 1,
                              textSize: 16.spMin,
                              textFontWeight: FontWeight.w500,
                              borderColor: AppColors.greyD1D5DC,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                            ),
                          ),
                          15.horizontalSpace,
                          Expanded(
                            child: CustomButton(
                              height: 40,
                              backGroundColor: AppColors.white,
                              borderRadius: 12,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              textFontWeight: FontWeight.w500,
                              textSize: 16.spMin,
                              title: AppStrings.viewProfile,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 18.w, vertical: 10),
      ),
    );
  }

  SizedBox userImages({String? image}) {
    return SizedBox(
      width: 65,
      height: 75,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: CustomCacheNetworkImage(
              width: 65,
              height: 65,
              fit: BoxFit.cover,
              borderRadius: 35,
              img: "${Constants.profilePhotoPathUrl}/$image",
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 5, right: 10),
              child: AppAssets.iconsMedal.svg(width: 0, height: 20),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _ratingRow() {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppAssets.iconsShineStar.png(width: 14, height: 14),
      xWidth(4.w),
      AppText(
        text: "4.5",
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w600,
        color: AppColors.black0A0A0A,
      ),
      AppText(
        text: "(89 reviews)",
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.black0A0A0A,
      ),
    ],
  );
}

Widget _locationRow({String? location}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppAssets.iconsLocation.svg(width: 14, height: 14),
      xWidth(4.w),
      AppText(
        text: location!,
        textSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.grey6A7282,
      ),
    ],
  );
}
