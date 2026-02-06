import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_assets.dart';
import '../../../../../constants/app_strings.dart';

class CustomerBadgeWidget extends StatelessWidget {
  final String title;
  const CustomerBadgeWidget({super.key, this.title = AppStrings.coreTrustBadges,
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppText(text: title,
          textSize: 21.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,),
        yHeight(5.spMin),

        // Top Row - 3 Badges
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildBadgeCard(
                    icon: AppAssets.iconsSelectedBadge,
                    label: AppStrings.verifiedProfile,
                    isActive: true, // Active badge
                  ),
                ),
                xWidth(16.spMin),
                Expanded(
                  child: _buildBadgeCard(
                    icon: AppAssets.iconsSelectedBadge,
                    label: AppStrings.licensedContractor,
                    isActive: false, // Inactive badge
                  ),
                ),
                xWidth(16.spMin),
                Expanded(
                  child: _buildBadgeCard(
                    icon: AppAssets.iconsSelectedBadge,
                    label: AppStrings.insured,
                    isActive: false, // Active badge
                  ),
                ),
              ],
            ),
          ),
        ),
        yHeight(5.spMin),

        // Bottom Row - 2 Badges
        Padding(
          padding: const EdgeInsets.only(right: 6.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              xWidth(16.spMin),
              Expanded(
                child: _buildBadgeCard(
                  icon: AppAssets.iconsSelectedBadge,
                  label: AppStrings.Bonded,
                  isActive: false, // Inactive badge
                ),
              ),
              xWidth(16.spMin),
              Expanded(
                child: _buildBadgeCard(
                  icon: AppAssets.iconsSelectedBadge,
                  label: AppStrings.BackgroundChecked,
                  isActive: true, // Active badge
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeCard({

    required String icon,
    required String label,
    bool isActive = true, // Default to active
  }) {
    return Opacity(
      opacity: isActive ? 1.0 : 0.4, // Dull when inactive
      child: Container(

        height: 120.w,
        padding: EdgeInsets.symmetric(vertical: 10.h, ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey6A7282.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            // Badge Icon
            SizedBox(
              width: 95.w,
              height: 55.w,
              child: icon.svg(
                colorFilter: ColorFilter.mode(
                  AppColors.orangeF9A200,
                  BlendMode.srcIn,
                ),
              ),
            ),
            yHeight(16.spMin),

            // Badge Label
            AppText(
              text: label,
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w600,
              color: AppColors.grey6A7282,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Helper methods (if not already in your exports.dart)
Widget yHeight(double height) => SizedBox(height: height);
Widget xWidth(double width) => SizedBox(width: width);