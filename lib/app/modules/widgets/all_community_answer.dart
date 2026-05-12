import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/models/question_listing_model.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'custom_cache_network_image_widget.dart';

class AllCommunityAnswer extends StatelessWidget {
  final List<Answers>? allAnser;
  const AllCommunityAnswer({super.key, this.allAnser});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.60, // 85% of screen height
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(width: 24), // Spacer for centering
                AppText(
                  text: 'All Answers',
                  textSize: 18.spMin,
                  fontFamily: AppStrings.fontFamilySFPro,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.close, size: 24, color: AppColors.black),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: allAnser?.length,
              itemBuilder: (context, index) {
                return _buildAnswerCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerCard(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyE5E7EB, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomCacheNetworkImage(
                img:
                    "${Constants.profilePhotoPathUrl}/${allAnser?[index].user?.photo ?? ""}",
                width: 60,
                height: 60,
                borderRadius: 30,
              ),
              xWidth(12.w),
              Column(
                children: [
                  AppText(
                    text: allAnser?[index].user?.fullName?.capitalize ?? "",
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  yHeight(5.h),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.purple155DFC,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check, size: 12, color: AppColors.white),
                        xWidth(4.w),
                        AppText(
                          text: 'Pro',
                          textSize: 12.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          yHeight(10.h),
          AppText(
            text: allAnser?[index].answers ?? "",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGrey515D6C,
          ).paddingOnly(left: 65.w),
          yHeight(10.h),
          AppText(
            text: '0 upvotes',
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.grey6A7282,
          ).paddingOnly(left: 65.w),
        ],
      ),
    );
  }
}
