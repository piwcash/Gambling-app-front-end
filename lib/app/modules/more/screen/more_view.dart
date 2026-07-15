import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/profile_card_shimmer.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import '../../../common_widget/custom_setting_list_tile.dart';
import 'more_controller.dart';

class MoreView extends GetView<MoreController> {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 108.h),
          children: [
            AppText(
              text: AppStrings.setting,
              textSize: 24.spMin,
              color: AppColors.whiteFCFDFD,
              fontWeight: FontWeight.w700,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            yHeight(18.h),
            GetBuilder<MoreController>(
              builder: (controller) {
                if (controller.isLoadProfile) {
                  return const ProfileCardShimmer();
                }
                return profileCard(controller: controller);
              },
            ),

            yHeight(18.h),
            GetBuilder<MoreController>(
              builder: (controller) =>
                  votesCard(token: controller.profileModel?.data?.tokens),
            ),
            yHeight(14.h),
            sectionTitle(title: AppStrings.setting),
            yHeight(8.h),
            _SettingsGroup(
              items: settingsItems,
              onItemTap: controller.onSettingItemTap,
            ),
            yHeight(8.h),
            sectionTitle(title: AppStrings.preference),
            yHeight(8.h),
            _SettingsGroup(
              items: preferenceItems,
              onItemTap: controller.onSettingItemTap,
            ),
            yHeight(8.h),
            sectionTitle(title: AppStrings.legal),
            yHeight(8.h),
            _SettingsGroup(
              items: legalItems,
              onItemTap: controller.onSettingItemTap,
            ),
            yHeight(16.h),
            CommonSettingsRow(
              title: AppStrings.logOut,
              prefixIcon: AppAssets.iconsLogOut,
              onTap: controller.onLogOutTap,
            ),
          ],
        ),
      ),
    );
  }
}

Widget profileCard({MoreController? controller}) {
  var data = controller?.profileModel?.data;
  return GestureDetector(
    onTap: () => Get.toNamed(Routes.EDIT_PROFILE),
    child: Container(
      padding: EdgeInsets.all(1.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF521F25), Color(0xFFCF4046), Color(0xFF1D1F22)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        height: 65.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B0306), Color(0xFF06080A)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Row(
          children: [
            (data?.profilePhoto?.isNotEmpty ?? false)
                ? CustomCacheNetworkImage(
                    img:
                        "${Constants.profilePhotoPathUrl}${data!.profilePhoto ?? ""}",
                    width: 50,
                    height: 50,
                    borderRadius: 25,
                    fit: BoxFit.contain,
                  )
                : AppAssets.imagesUserPhoto.png(
                    width: 48.w,
                    height: 48.w,
                    fit: BoxFit.cover,
                  ),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: data?.fullName ?? "Not update",
                    textSize: 20.spMin,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                  yHeight(2.h),
                  AppText(
                    text: data?.email ?? "None",
                    textSize: 14.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ],
              ),
            ),

            AppAssets.iconsChevronDown.svg(),
          ],
        ),
      ),
    ),
  );
}

Widget votesCard({String? token}) {
  return Container(
    padding: const EdgeInsets.all(1),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.redC62929),
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Container(
      height: 60.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF160A0B),
        borderRadius: BorderRadius.circular(11.r),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF160A0B),
            AppColors.black0D1114.withValues(alpha: 0.96),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          AppAssets.imagesBalance.png(
            width: 55.w,
            height: 45.h,
            fit: BoxFit.contain,
          ),
          xWidth(5.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: 'Your Balance',
                  color: AppColors.grey929292,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      text: token ?? "0",
                      textSize: 24.spMin,
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                    xWidth(4.w),
                    Padding(
                      padding: EdgeInsets.only(bottom: 3.h),
                      child: AppText(
                        text: 'Votes',
                        color: AppColors.grey929292,
                        textSize: 12.spMin,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Get.toNamed(Routes.VOTE_BALANCE),
            child: AppAssets.iconsAddVote.svg(),
          ),
        ],
      ),
    ),
  );
}

Widget sectionTitle({String? title}) {
  return AppText(
    text: title.toString().toUpperCase(),
    color: AppColors.grey929292,
    textSize: 14.spMin,
    fontWeight: FontWeight.w500,
    fontFamily: AppStrings.fontFamilyManrope,
  );
}

class _SettingsGroup extends StatelessWidget {
  final List<MoreSettingItemModel> items;
  final ValueChanged<MoreSettingItemModel> onItemTap;

  const _SettingsGroup({required this.items, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final item in items) ...[
          CommonSettingsRow(
            prefixIcon: item.prefixIcon,
            title: item.title,
            onTap: () => onItemTap(item),
          ),
          if (item != items.last) yHeight(12.h),
        ],
      ],
    );
  }
}
