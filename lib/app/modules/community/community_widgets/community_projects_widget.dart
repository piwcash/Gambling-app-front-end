import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_assets.dart';
import '../../widgets/app_text.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String imageAsset;
  final String price;
  final String completionTime;
  final String location;
  final int likes;
  final Widget? icon;
  final VoidCallback? onAskAboutThis;
  final VoidCallback? onLike;

  const ProjectCard({
    super.key,
    required this.title,
    required this.imageAsset,
    required this.price,
    required this.completionTime,
    required this.location,
    required this.likes,
    this.onAskAboutThis,
    this.onLike,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          AppText(
            text: title,
            textSize: 16.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),

          const SizedBox(height: 12),

          /// IMAGE (Before / After)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AppAssets.imagesSample.png(height: 150.h),
          ),

          const SizedBox(height: 12),

          /// PRICE + TIME
          Row(
            children: [
              AppText(
                text: price,
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              const SizedBox(width: 6),
              AppText(
                text: "- Completed in $completionTime",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.blue4A5565,
              ),
            ],
          ),

          const SizedBox(height: 12),

          Divider(height: 1, thickness: 1,color: AppColors.greyE5E5E5,),

          /// LOCATION + LIKE + ACTION
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppAssets.iconsLocation.svg(
                    color: AppColors.blue1E2939,
                    width: 18,
                    height: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    location,
                    style: const TextStyle(color: Colors.black),
                  ),
                ],
              ),

              GestureDetector(
                onTap: onLike,
                child: Row(
                  children: [
                    AppAssets.iconsThumbsUp.svg(

                      width: 18,
                      height: 18,
                    ),
                    const SizedBox(width: 4, height: 5,),
                    Text(
                      "$likes Like${likes != 1 ? 's' : ''}",
                      style: const TextStyle(color: AppColors.grey733E0A),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              GestureDetector(
                onTap: onAskAboutThis,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      AppAssets.iconsMessageCirclePlus.svg(
                        color: AppColors.grey733E0A,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "Ask About This",
                        style: TextStyle(
                          color: AppColors.grey733E0A,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}