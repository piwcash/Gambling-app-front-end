import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.screens,
        ),
      ),

      bottomNavigationBar: Obx(
        () => _TransparentBottomNavBar(
          controller: controller,
          selectedIndex: controller.selectedIndex.value,
        ),
      ),
    );
  }
}

class _TransparentBottomNavBar extends StatelessWidget {
  final DashboardController controller;
  final int selectedIndex;

  const _TransparentBottomNavBar({
    required this.controller,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          color: AppColors.transparent,
          child: Container(
            height: 58.h + MediaQuery.paddingOf(context).bottom,
            padding: EdgeInsets.fromLTRB(
              7.w,
              11.h,
              7.w,
              2.h + MediaQuery.paddingOf(context).bottom,
            ),
            decoration: BoxDecoration(
              color: AppColors.grey1C2024.withValues(alpha: 0.72),
              border: Border(
                top: BorderSide(
                  color: AppColors.grey1C2024.withValues(alpha: 0.8),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(controller.navItems.length, (index) {
                final item = controller.navItems[index];
                return _NavItem(
                  label: item.label,
                  selectedIcon: item.selectedIcon,
                  unselectedIcon: item.unselectedIcon,
                  selected: selectedIndex == index,
                  onTap: () => controller.onTabSelected(index),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String selectedIcon;
  final String? unselectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.selectedIcon,
    required this.label,
    required this.onTap,
    this.unselectedIcon,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.redFF2C32 : AppColors.grey929292;
    final icon = selected ? selectedIcon : unselectedIcon ?? selectedIcon;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _NavIcon(asset: icon, color: color),
              SizedBox(height: 2.h),
              AppText(
                text: label,
                color: color,
                textSize: 14.spMin,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                fontFamily: AppStrings.fontFamilyManrope,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final String asset;
  final Color color;

  const _NavIcon({required this.asset, required this.color});

  @override
  Widget build(BuildContext context) {
    final size = 24.w;

    if (asset.toLowerCase().endsWith('.png')) {
      return asset.png(
        width: size,
        height: size,
        fit: BoxFit.contain,
        color: color,
      );
    }

    return asset.svg(width: size, height: size, color: color);
  }
}
