import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../pro/pro_create_business_details/pro_create_business_details_controller.dart';
import '../../widgets/app_text.dart';
import '../community_widgets/community_spotlight_widget.dart';

class SpotlightTabView extends GetView<CommunityController> {
  const SpotlightTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommunityController>(
      builder: (controller) => Column(
        children: [
          yHeight(10.h),
          _subTabsWidget(),
          yHeight(12.h),
          _featuredHeader(),
          yHeight(10.h),
          Expanded(child: _prosList()),
        ],
      ),
    );
  }

  Widget _subTabsWidget() {
    final categoryController =
        Get.isRegistered<ProCreateBusinessDetailsController>()
        ? Get.find<ProCreateBusinessDetailsController>()
        : Get.put(ProCreateBusinessDetailsController());

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28,
        child: GetBuilder<CommunityController>(
          id: 'spotlightSubTabs',
          builder: (ctrl) {
            final categories = categoryController.categoryModel?.data ?? [];
            final tabs = <String>[
              'All',
              'Near You',
              ...categories.map((category) => category.categoryName ?? ''),
            ];
            return ListView.separated(
              itemCount: tabs.length,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                final isSelected =
                    ctrl.selectedSpotlightTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    ctrl.setSelectedSpotlightTab(
                      index,
                      categories: tabs[index].toLowerCase(),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.yellowFDC700
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isSelected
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
    if (controller.isLoadSpotLight) {
      return Center(child: CircularProgressIndicator(color: Colors.amber));
    }
    if (controller.proSpotLightModel?.data?.isEmpty ?? false) {
      return Center(
        child: AppText(
          text: AppStrings.noSpotLight,
          textSize: 16.spMin,
          color: AppColors.grey6A7282,
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: controller.proSpotLightModel?.data?.length ?? 0,
      separatorBuilder: (_, __) => yHeight(14.h),
      itemBuilder: (context, index) {
        final spotLight = controller.proSpotLightModel?.data![index];
        return SpotlightCard(
          name: spotLight?.fullName?.capitalize ?? "",
          category: (spotLight?.specialization?.isEmpty ?? true)
              ? "Unknown"
              : spotLight?.specialization?.first.categoryName ?? "",
          rating: 4.5,
          reviews: 89,
          location: spotLight?.location ?? "Unknown",
          showBadges: index == 0,
          isVerified: true,
          images: spotLight?.photo ?? "",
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
          onContact: () {},
          onViewProfile: () {},
          recentWorkImages: spotLight?.portfolio ?? [],
        );
      },
    );
  }
}
