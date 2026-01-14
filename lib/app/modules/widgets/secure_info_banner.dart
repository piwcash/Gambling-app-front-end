import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class SecureInfoBanner extends StatelessWidget {
  final String title;
  final String description;

  const SecureInfoBanner({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.yellowFFFBEB,

        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.yellowFEE685),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          AppAssets.iconsBuilding.svg(),

          5.horizontalSpace,

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title,
                  fontWeight: FontWeight.w500,
                  textSize: 16.spMin,
                  color: AppColors.black,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
                const SizedBox(height: 4),
                AppText(
                  text: description,
                  fontWeight: FontWeight.w400,
                  textSize: 12.spMin,
                  color: AppColors.blue4A5565,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
