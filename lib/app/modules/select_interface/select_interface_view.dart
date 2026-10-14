import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'select_interface_controller.dart';

class SelectInterfaceView extends GetView<SelectInterfaceController> {
  const SelectInterfaceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: const SafeArea(child: _InterfaceSelection()),
    );
  }
}

class _InterfaceSelection extends GetView<SelectInterfaceController> {
  const _InterfaceSelection();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 30.h, 16.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAssets.imagesSelectUser.png(
              width: 84.w,
              height: 84.w,
              fit: BoxFit.contain,
            ),
            yHeight(20.h),
            AppText(
              text: 'Choose your interface',
              textSize: 27.spMin,
              fontWeight: FontWeight.w700,
            ),
            yHeight(5.h),
            AppText(
              text:
                  'Select how you want to use the app. You can change this anytime from settings.',
              textSize: 16.spMin,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w400,
              lineHeight: 1.4,
            ),
            yHeight(25.h),
            _interfaceCard(
              title: 'User',
              description:
                  'Participate in voting, support your favorite players, and engage with the community',
              icon: Icons.person_outline_rounded,
            ),
            yHeight(15.h),
            _interfaceCard(
              title: 'Agent',
              description:
                  'Manage Player profiles, handle assignments, and connect with teams and fans.',
              icon: Icons.business_center_outlined,
            ),
            yHeight(54.h),
            CommonButton(
              title: 'Continue',
              borderRadius: 10,
              textSize: 14.spMin,
              onPressed: controller.onContinue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _interfaceCard({
    required String title,
    required String description,
    required IconData icon,
  }) {
    final isSelected = controller.selectedInterface.value == title;

    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? const Color(0xFF1B0C0E) : AppColors.black0D1114,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: BorderSide(
            color: isSelected ? AppColors.amaranth : AppColors.black1C2024,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => controller.selectInterface(title),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? AppColors.amaranth
                        : AppColors.mineShaft,
                  ),
                  child: Icon(icon, size: 28.spMin, color: AppColors.white),
                ),
                xWidth(14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: title,
                        textSize: 20.spMin,
                        fontWeight: FontWeight.w600,
                      ),
                      yHeight(5.h),
                      AppText(
                        text: description,
                        textSize: 14.spMin,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey929292,
                        lineHeight: 1.35,
                      ),
                    ],
                  ),
                ),
                xWidth(12.w),
                Padding(
                  padding: EdgeInsets.only(top: 26.h),
                  child: Container(
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? AppColors.amaranth
                          : AppColors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.amaranth
                            : AppColors.grey36454C,
                      ),
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check_rounded,
                            size: 19.spMin,
                            color: AppColors.white,
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
