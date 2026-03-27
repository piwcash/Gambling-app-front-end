import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/app_text.dart';
import '../pro_community_controller.dart';
import '../pro_community_widget/pro_community_spotlight_widget.dart';

/// Pro Spotlight tab (matches the UI schema in your screenshot).
/// Plug this into your `IndexedStack` (you already did: `ProSpotlightTabView()`).
class ProSpotlightTabView extends GetView<ProCommunityController> {
  const ProSpotlightTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _askRow(),
        const Divider(height: 1),
        yHeight(10.h),
        _subTabsWidget(), // Near You / Kitchen / Roofing / ...
        yHeight(12.h),
        _featuredHeader(),
        yHeight(10.h),
        Expanded(child: _prosList()),
      ],
    );
  }

  Widget _askRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          AppText(
            text: "Ask the Community",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          xWidth(12.w),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Ask here...",
                hintStyle: TextStyle(
                  fontSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                isDense: true,
              ),
              style: TextStyle(
                fontSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
          ),
          xWidth(12.w),
          GestureDetector(
            onTap: () {
              // TODO: open post/ask flow
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.yellowFDC700,
                borderRadius: BorderRadius.circular(6),
              ),
              child: AppText(
                text: "Post",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _subTabsWidget() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28,
        child: GetBuilder<ProCommunityController>(
          id: 'spotlightSubTabs',
          builder: (ctrl) {
            // Fallback list if controller doesn't have spotlight tabs yet.
            final tabs = ctrl.spotlightSubTabs;

            final selectedIndex = ctrl.selectedSpotlightTabIndex.value;

            return ListView.separated(
              itemCount: tabs.length,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                final isActive = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    ctrl.setSelectedSpotlightTab(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.yellowFDC700
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isActive
                            ? AppColors.yellowFDC700
                            : AppColors.grey6A7282.withValues(alpha: 0.3),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: AppText(
                      text: tabs[index],
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _featuredHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          xWidth(6.w),
          AppText(
            text: "Featured Pros This Week",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }

  Widget _prosList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: 2,
      separatorBuilder: (_, __) => yHeight(14.h),
      itemBuilder: (context, index) {
        return ProSpotlightCard(
          isFeatured: index == 0,
          name: index == 0 ? "Daniel M, Builders" : "Apex Roofing Solutions",
          category: index == 0
              ? "Kitchen & Bath Remodeling"
              : "Roofing & Exterior",
          rating: 4.5,
          reviews: 89,
          location: "Los Angeles, CA",
          showBadges: index == 0,
          isVerified: true,
          badges: index == 0
              ? [
                  BadgeData(
                    icon: SizedBox(
                      width: 14,
                      height: 14,
                      child: AppAssets.iconsZap.png(
                        width: 16,
                        height: 16,
                        color: AppColors.grey6A7282,
                      ),
                    ),
                    label: "Fast Response",
                  ),
                  BadgeData(
                    icon: SizedBox(
                      width: 14,
                      height: 14,
                      child: AppAssets.iconsDollarSign.svg(
                        width: 16,
                        height: 16,
                        color: AppColors.grey6A7282,
                      ),
                    ),
                    label: "Fair Pricing",
                  ),
                ]
              : [],
          onContact: () {
            // TODO: Handle contact action
          },
          onViewProfile: () {
            // TODO: Handle view profile action
          },
          recentWorkImages: const [
            AppAssets.imagesSample,
            AppAssets.imagesSample,
            AppAssets.imagesSample,
          ],
        );
      },
    );
  }
}
