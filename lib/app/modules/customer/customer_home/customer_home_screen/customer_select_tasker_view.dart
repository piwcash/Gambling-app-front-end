import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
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
          AppAssets.iconsFilter
              .svg(width: 20.w)
              .paddingOnly(bottom: 8.h, right: 10.w),
        ],
      ),
      body: Column(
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
          ListView.builder(
            shrinkWrap: true,
            itemCount: 2,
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
                  ],
                ),
              ).paddingSymmetric(vertical: 12);
            },
          ),
        ],
      ).paddingSymmetric(horizontal: 15),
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
