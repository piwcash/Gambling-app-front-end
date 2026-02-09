import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/customer_bids/customer_bids_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_view.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_more_view.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_recent_chat_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_view.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'customer_bottom_navbar_controller.dart';

class CustomerBottomNavbarView extends StatelessWidget {
  const CustomerBottomNavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerBottomNavbarController());

    // Customer dashboard tab views
    final pages = [
      const CustomerHomeView(),
      const CustomerBidsView(),
      const SizedBox(),
      // Common recent chat view
      const ProRecentChatView(),
      // Common setting view
      const CustomerMoreView(),
    ];

    return Obx(
      () => Scaffold(
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: _CustomBottomNavBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          onAddTap: controller.onAddTap,
        ),
      ),
    );
  }
}

class _CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  const _CustomBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              color: AppColors.black.withValues(alpha: 0.08),
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildTabItem(
              icon: AppAssets.iconsUnselectedHome,
              label: AppStrings.home.tr,
              index: 0,
              isActive: currentIndex == 0,
              onTap: onTap,
            ),

            _buildTabItem(
              icon: AppAssets.iconsUnselectedBid,
              label: AppStrings.bids.tr,
              index: 1,
              isActive: currentIndex == 1,
              onTap: onTap,
            ),

            _buildCenterTab(
              index: 2,
              isActive: currentIndex == 2,
              onTap: onTap,
            ),

            _buildTabItem(
              icon: AppAssets.iconsInbox,
              label: AppStrings.inbox.tr,
              index: 3,
              isActive: currentIndex == 3,
              onTap: onTap,
            ),

            _buildTabItem(
              icon: AppAssets.iconsUnselectedMore,
              label: AppStrings.more.tr,
              index: 4,
              isActive: (currentIndex == 4),
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }

  // Nav tab item
  Widget _buildTabItem({
    required String icon,
    required String label,
    required int index,
    required bool isActive,
    required Function(int) onTap,
  }) {
    final color = isActive ? AppColors.yellowA65F00 : AppColors.grey6A7282;
    return InkWell(
      onTap: () => onTap(index),
      splashColor: AppColors.yellowA65F00.withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            width: 18.w,
            height: 18.h,
          ),
          yHeight(5.h),
          AppText(text: label, textSize: 14.spMin, color: color),
        ],
      ),
    );
  }

  // Nav central tab item
  Widget _buildCenterTab({
    required int index,
    required bool isActive,
    required Function(int) onTap,
  }) {
    return InkWell(
      onTap: () => onTap(index),
      child: Container(
        padding: EdgeInsets.all(10.dm),
        decoration: BoxDecoration(
          color: AppColors.yellowFFF085,
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset(
          AppAssets.iconsAdd,
          colorFilter: ColorFilter.mode(AppColors.brown432004, BlendMode.srcIn),
          width: 24.w,
          height: 24.h,
        ),
      ),
    );
  }
}
