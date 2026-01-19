import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignatureCard extends StatelessWidget {
  final String title;
  final String name;
  final String signedDate;

  const SignatureCard({
    super.key,
    required this.title,
    required this.name,
    required this.signedDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: AppColors.yellowFEDE85.withValues(alpha: .3),
        border: Border.all(color: AppColors.yellowFEDE85),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          yHeight(5.h),
          AppText(
            text: title,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          yHeight(15.h),

          /// Inner Signature Box
          Container(
            width: Get.width,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.yellowFEDE85),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: AppText(
                  text: name,
                  textSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ),
          ),

          yHeight(15.h),
          AppText(
            text: "Signed on: $signedDate",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          yHeight(5.h),
        ],
      ),
    );
  }
}
