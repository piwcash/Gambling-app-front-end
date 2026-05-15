import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../models/pro_spotlight_model.dart';
import '../../../routes/app_pages.dart';
import '../../widgets/app_text.dart';

class SpotlightCard extends StatelessWidget {
  const SpotlightCard({
    super.key,
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.location,
    required this.recentWorkImages,
    required this.onContact,
    required this.onViewProfile,
    this.isFeatured = false,
    this.showBadges = false,
    this.badges = const [],
    this.avatarUrl,
    this.isVerified = false,
    this.images,
  });

  final String name;
  final String category;
  final double rating;
  final int reviews;
  final String location;
  final List<Portfolio>? recentWorkImages;
  final VoidCallback onContact;
  final VoidCallback onViewProfile;
  final bool isFeatured;
  final bool showBadges;
  final List<BadgeData> badges;
  final String? avatarUrl;
  final bool isVerified;
  final String? images;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.greyE5E7EB),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            offset: const Offset(0, 6),
            color: Colors.black.withValues(alpha: 0.06),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isFeatured) _featuredRibbon(),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _avatar(),
                xWidth(12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppText(
                            text: name,
                            textSize: 18.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                          xWidth(1.w),
                          if (isVerified)
                            const Icon(
                              Icons.verified,
                              size: 18,
                              color: Colors.teal,
                            ),
                        ],
                      ),
                      yHeight(4.h),
                      AppText(
                        text: category,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey6A7282,
                      ),
                      yHeight(8.h),
                      Row(
                        children: [
                          _ratingRow(),
                          xWidth(14.w),
                          Expanded(child: _locationRow()),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (showBadges && badges.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: badges
                    .map((badge) => _badgeChip(badge.icon, badge.label))
                    .toList(),
              ),
            ),
            yHeight(12.h),
          ],
          if (recentWorkImages?.isNotEmpty ?? false) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: AppText(
                text: AppStrings.recentWork,
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
            yHeight(10.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SizedBox(
                height: 119,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: recentWorkImages?.length ?? 0,
                  separatorBuilder: (_, __) => xWidth(10.w),
                  itemBuilder: (context, index) {
                    return CustomCacheNetworkImage(
                      img:
                          "${Constants.profileDocumentPathUrl}/${recentWorkImages?[index].file ?? ""}",
                      width: 122,
                    );
                  },
                ),
              ),
            ),
            yHeight(14.h),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onContact,
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.yellowFDC700,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: AppText(
                        text: AppStrings.contactPro,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
                xWidth(12.w),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.SPOTLIGHT_PROFILE_MANAGEMENT);
                    },
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.grey6A7282.withValues(alpha: 0.25),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: AppText(
                        text: AppStrings.viewProfile,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _featuredRibbon() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(14),
        topRight: Radius.circular(14),
      ),
      child: Container(
        height: 38,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3A600), Color(0xFF00C853)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        alignment: Alignment.center,
        child: AppText(
          text: AppStrings.featuredProfessional,
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
      ),
    );
  }

  Widget _avatar() {
    return SizedBox(
      width: 60,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Avatar image
          Align(
            alignment: Alignment.center,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: images != null
                  ? Image.network(
                      "${Constants.profilePhotoPathUrl}/$images",
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _defaultAvatar();
                      },
                    )
                  : _defaultAvatar(),
            ),
          ),
          // Medal overlay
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

  Widget _defaultAvatar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppColors.greyE5E7EB,
      ),
      child: AppAssets.iconsGuideuser.png(width: 60, height: 60),
    );
  }

  Widget _ratingRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppAssets.iconsShineStar.png(width: 14, height: 14),
        xWidth(4.w),
        AppText(
          text: "$rating ",
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w600,
          color: AppColors.black0A0A0A,
        ),
        AppText(
          text: "($reviews reviews)",
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w400,
          color: AppColors.black0A0A0A,
        ),
      ],
    );
  }

  Widget _locationRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppAssets.iconsLocation.svg(width: 14, height: 14),
        xWidth(4.w),
        Expanded(
          child: AppText(
            text: location,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.grey6A7282,
          ),
        ),
      ],
    );
  }

  Widget _badgeChip(Widget icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.grey6A7282.withValues(alpha: 0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          xWidth(6.w),
          AppText(
            text: label,
            textSize: 12.5.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }
}

/// Data class for badge information
class BadgeData {
  final Widget icon;
  final String label;

  const BadgeData({required this.icon, required this.label});
}
