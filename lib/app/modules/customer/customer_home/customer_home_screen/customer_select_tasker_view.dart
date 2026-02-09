import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/sort_by_bottom_sheet.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_bottom_sheet.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/modules/widgets/custome_read_more.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class CustomerSelectTaskerView extends StatelessWidget {
  const CustomerSelectTaskerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(
        title: AppStrings.selectTasker,
        actions: [
          InkWell(
            onTap: () => BottomSheetCommon.showSheet(
              SortByBottomSheet(),
              context: context,
            ),
            child: AppAssets.iconsFilter
                .svg(width: 20.w)
                .paddingOnly(bottom: 8.h, right: 10.w),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                selecterList(title: AppStrings.withAWeek),
                xWidth(10.w),
                selecterList(title: AppStrings.flexible),
                xWidth(10.w),
                selecterList(title: AppStrings.price, color: AppColors.white),
              ],
            ).paddingSymmetric(vertical: 20),
            AppText(
              text: AppStrings.sortedBy,
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
            ),
            yHeight(10.h),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) {
                return CommonMaterialCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomCacheNetworkImage(
                            img: AppStrings.userNetworkImg,
                            shape: ImageShape.circle,
                            size: 52.w,
                          ),
                          xWidth(10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: "Price Loz",
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                              ),
                              Row(
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: userTextSpan(
                                        rating: "⭐ 4.5",
                                        review: ' (31 review)',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          AppText(
                            text: "\$70,62/hr",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.yellowA65F00,
                          ),
                        ],
                      ),
                      yHeight(10.h),
                      // Minimum required
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppAssets.iconsHr.svg(),
                          xWidth(8.w),
                          AppText(
                            text: AppStrings.minimunRequired,
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blue1E2939,
                          ),
                          Spacer(),
                          cartStatus(),
                        ],
                      ),
                      yHeight(10.h),
                      // Task overall
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppAssets.iconsCircleCheck.svg(),
                          xWidth(6.w),
                          AppText(
                            text: AppStrings.taskOverall,
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blue1E2939,
                          ),
                        ],
                      ),
                      yHeight(17.h),
                      ReadMoreText(
                        text:
                            'Regular cleaning, deep cleaning, move-in/move-out services.I bring all the nexcessary supplies and use aco-friendly products Regular cleaning, deep cleaning, move-in/move-out services',
                      ),
                    ],
                  ),
                ).paddingSymmetric(vertical: 8);
              },
            ),
          ],
        ).paddingSymmetric(horizontal: 15),
      ),
    );
  }

  Container cartStatus() {
    return Container(
      height: 29,
      width: 29,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.yellowA65F00,
      ),
      child: Center(
        child: AppText(
          text: "hr",
          textSize: 9.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
    );
  }
}

Widget selecterList({String? title, Color? color}) {
  return Expanded(
    child: CustomButton(
      height: 43,
      backGroundColor: color ?? AppColors.yellowFDC700,
      borderRadius: 12,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      textFontWeight: FontWeight.w500,
      textSize: 16.spMin,
      title: title,
    ),
  );
}

List<TextSpan> userTextSpan({String? rating, String? review}) {
  return [
    TextSpan(
      text: rating,
      style: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
    TextSpan(
      text: review,
      style: TextStyle(
        color: AppColors.grey6A7282,
        fontWeight: FontWeight.w400,
        fontSize: 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}
