import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_text.dart';
import '../community_widgets/community_spotlight_widget.dart';

/// Pro Spotlight tab (matches the UI schema in your screenshot).
/// Plug this into your `IndexedStack` (you already did: `ProSpotlightTabView()`).
class ProSpotlightTabView extends GetView<CommunityController> {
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
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
          xWidth(12.w),
          Expanded(
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.grey6A7282.withOpacity(0.25),
                ),
              ),
              child: AppText(
                text: "Ask here...",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
              ),
            ),
          ),
          xWidth(12.w),
          GestureDetector(
            onTap: () {
              // TODO: open post/ask flow
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.yellowFDC700,
                borderRadius: BorderRadius.circular(6),
              ),
              child: AppText(
                text: "Post",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Chips row UI.
  ///
  /// NOTE:
  /// Your controller currently has QnA sub tabs (`qnaSubTabs`, `selectedQnaTabIndex`).
  /// For Spotlight, either:
  /// - create `spotlightSubTabs` + `selectedSpotlightTabIndex` + `setSelectedSpotlightTab()`
  /// OR
  /// - temporarily reuse QnA's ones (not recommended long-term).
  Widget _subTabsWidget() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 32.h,
        child: GetBuilder<CommunityController>(
          id: 'spotlightSubTabs',
          builder: (ctrl) {
            // Fallback list if controller doesn't have spotlight tabs yet.
            final tabs = ctrl.spotlightSubTabs ??
                const ["Near You", "Kitchen", "Roofing", "Pavers", "Solar"];

            final selectedIndex = ctrl.selectedSpotlightTabIndex?.value ?? 0;

            return ListView.separated(
              itemCount: tabs.length,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                final isActive = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    if (ctrl.setSelectedSpotlightTab != null) {
                      ctrl.setSelectedSpotlightTab!(index);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.yellowFDC700 : AppColors
                          .white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isActive
                            ? AppColors.yellowFDC700
                            : AppColors.grey6A7282.withOpacity(0.3),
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
          const Icon(Icons.star_border_rounded, size: 20),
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
          category:
          index == 0 ? "Kitchen & Bath Remodeling" : "Roofing & Exterior",
          rating: 4.5,
          reviews: 89,
          location: "Los Angeles, CA",
          showBadges: index == 0,
          isVerified: true,
          badges: index == 0
              ? const [
            BadgeData(
              icon: Icons.flash_on_outlined,
              label: "Fast Response",
            ),
            BadgeData(
              icon: Icons.attach_money,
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
            "assets/images/sample.png",
            "assets/images/sample.png",
            "assets/images/sample.png",
          ],
        );
      },
    );
  }
}