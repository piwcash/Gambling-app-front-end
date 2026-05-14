import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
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
  final int? isLike;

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
    this.isLike,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Outer margin: horizontal 16 (like screenshot), vertical 6
      margin: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 6.h),

      // Inner padding: tighter to match image
      padding: EdgeInsets.all(14.w),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyE5E7EB, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          AppText(
            text: title,
            textSize: 17.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w700,
            color: AppColors.blue101828,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 10.h),

          /// IMAGE (Before / After)
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: SizedBox(
              height: 160.h,
              width: double.infinity,
              child: imageAsset.isEmpty
                  ? AppAssets.imagesSample.png(fit: BoxFit.cover)
                  : CustomCacheNetworkImage(img: imageAsset),
            ),
          ),

          SizedBox(height: 12.h),

          /// PRICE + TIME
          Row(
            children: [
              AppText(
                text: price,
                textSize: 18.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: AppText(
                  text: '- Completed in $completionTime',
                  textSize: 13.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.blue4A5565,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          Divider(height: 1, thickness: 1, color: AppColors.greyE5E7EB),

          SizedBox(height: 10.h),

          /// LOCATION + LIKE + ACTION
          Row(
            children: [
              // Location
              AppAssets.iconsLocation.svg(
                color: AppColors.blue1E2939,
                width: 18.w,
                height: 18.w,
              ),
              SizedBox(width: 1.w),
              Expanded(
                child: AppText(
                  text: location,
                  textSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blue101828,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // Like
              GestureDetector(
                onTap: onLike,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (isLike == 0)
                          ? AppAssets.iconsThumbsUp.svg(
                              width: 16.w,
                              height: 16.w,
                            )
                          : AppAssets.iconsLikeFill.svg(
                              width: 16.w,
                              height: 16.w,
                            ),
                      SizedBox(width: 1.w),
                      AppText(
                        text: ' $likes Like${likes != 1 ? 's' : ''}',
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey733E0A,
                      ),
                    ],
                  ),
                ),
              ),

              // Ask about this
              GestureDetector(
                onTap: onAskAboutThis,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      AppAssets.iconsMessageCirclePlus.svg(
                        color: AppColors.grey733E0A,
                        width: 18.w,
                        height: 18.w,
                      ),
                      SizedBox(width: 1.w),
                      AppText(
                        text: AppStrings.askAboutThis,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey733E0A,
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
