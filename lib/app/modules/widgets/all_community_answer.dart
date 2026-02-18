import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllCommunityAnswer extends StatelessWidget {
  const AllCommunityAnswer({super.key});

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
          // Header with title and close button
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

          // Divider
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 3, // Replace with actual answer count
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
          // User info row
          Row(
            children: [
              // User avatar
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AppAssets.iconsGuideuser.png(width: 60),
              ),
              xWidth(12.w),
              Expanded(
                child: Row(
                  children: [
                    AppText(
                      text: 'Mike - Apex Roofing',
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                    xWidth(8.w),
                    // Pro badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blue1E2939,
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
              ),
            ],
          ),
          yHeight(12.h),
          // Answer text
          AppText(
            text:
                "That's actually a very competitive price! For a 2,500 sq ft home with quality materials, typical range is \$25k-\$35k depending on pitch, access, and material choice. Make sure they include tear-off, new underlayment, and proper ventilation.",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGrey515D6C,
          ),
          yHeight(12.h),
          // Upvotes
          Row(
            children: [
              Icon(Icons.arrow_upward, size: 16, color: AppColors.grey6A7282),
              xWidth(4.w),
              AppText(
                text: '45 upvotes',
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.grey6A7282,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
