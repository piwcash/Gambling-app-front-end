import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/models/pro_bottom_nav_model.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'pro_bottom_navbar_controller.dart';

class ProBottomNavbarView extends GetView<ProBottomNavbarController> {
  const ProBottomNavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.pages,
        ),
      ),
      bottomNavigationBar: _BottomNavBar(),
    );
  }
}

class _BottomNavBar extends GetView<ProBottomNavbarController> {
  const _BottomNavBar({super.key});

  final items = const [
    ProBottomNavItem(
      activeIcon: AppAssets.iconsHouse,

      inactiveIcon: AppAssets.iconsUnselectedHome,
      label: 'Home',
    ),
    ProBottomNavItem(
      activeIcon: AppAssets.iconsSelectedBid,
      inactiveIcon: AppAssets.iconsUnselectedBid,
      label: 'Bids',
    ),
    ProBottomNavItem(
      activeIcon: AppAssets.iconsSelectedChat,
      inactiveIcon: AppAssets.iconsMessage,
      label: 'Messages',
    ),
    ProBottomNavItem(
      activeIcon: AppAssets.iconsSelectedBid,
      inactiveIcon: AppAssets.iconsUnselectedBid,
      label: 'Agreements',
    ),
    ProBottomNavItem(
      activeIcon: AppAssets.iconsSelectedMore,
      inactiveIcon: AppAssets.iconsUnselectedMore,
      label: 'More',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 10),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = controller.selectedIndex.value == index;

              final item = items[index];

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => controller.changeIndex(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      isSelected ? item.activeIcon : item.inactiveIcon,
                      height: 24,
                    ),
                    4.verticalSpace,

                    AppText(
                      text: item.label,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,

                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColors.yellowA65F00
                          : AppColors.grey6A7282,

                      // TextStyle(
                      //   fontSize: 12,
                      //   fontWeight: isSelected
                      //       ? FontWeight.w600
                      //       : FontWeight.w400,

                      // ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
