import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/constants.dart';
import 'custom_cache_network_image_widget.dart';

class SignatureCard extends StatelessWidget {
  final String title;
  final String? name;
  final String signedDate;
  final String? signature;

  const SignatureCard({
    super.key,
    required this.title,
    this.name,
    required this.signedDate,
    this.signature,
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
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.yellowFEDE85),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: CustomCacheNetworkImage(
                width: Get.width,
                height: 80.h,
                img: '${Constants.profileDocumentPathUrl}/$signature',
                size: 200.spMin,
                fit: BoxFit.contain,
              ),
            ),
          ),

          yHeight(15.h),
          AppText(
            text: "Signed on: ${signedDate.isEmpty ? "Not sign" : signedDate}",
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
