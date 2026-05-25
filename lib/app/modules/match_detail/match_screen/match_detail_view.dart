import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/lineup_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/overview_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/standings_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/statics_widget.dart';
import 'match_detail_controller.dart';

class MatchDetailView extends GetView<MatchDetailController> {
  const MatchDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          children: [
            CommonHeader(
              title: AppStrings.matchDetails,
              actionWidget: AppAssets.iconsFavourites.svg(
                color: AppColors.amaranth,
                width: 23.w,
              ),
            ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
            leagueBar(),
            scoreHeader(),
            yHeight(5.h),
            Obx(
              () => _MatchTabs(
                controller: controller,
                selectedIndex: controller.selectedTabIndex.value,
              ),
            ),
            yHeight(16.h),
            Obx(
              () => _SelectedTabBody(index: controller.selectedTabIndex.value),
            ),
          ],
        ),
      ),
    );
  }
}

Widget leagueBar() {
  return Container(
    height: 42.h,
    padding: EdgeInsets.symmetric(horizontal: 12.w),
    decoration: BoxDecoration(color: AppColors.black0D1114),
    child: Row(
      children: [
        Icon(
          Icons.sports_soccer_rounded,
          color: AppColors.white,
          size: 16.spMin,
        ),
        xWidth(6.w),
        AppText(
          text: 'Premier League',
          textSize: 18.spMin,
          fontWeight: FontWeight.w600,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
        ),
        const Spacer(),
        AppAssets.iconsLive.svg(),
      ],
    ),
  );
}

Widget scoreHeader() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            teamScoreSide(name: 'Man United'),
            scoreBlock(),
            teamScoreSide(name: 'Arsenal'),
          ],
        ),
        yHeight(10.h),
        AppText(
          text: '07 May 2026, 08:30 PM',
          color: AppColors.grey929292,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
        yHeight(3.h),
        AppText(
          text: 'Old Trafford, Manchester',
          color: AppColors.grey929292,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    ),
  );
}

Widget teamScoreSide({String? name}) {
  return Column(
    children: [
      AppAssets.imagesManchester.png(width: 56.w, height: 56.w),
      yHeight(7.h),
      AppText(
        text: name!,
        fontWeight: FontWeight.w700,
        fontFamily: AppStrings.fontFamilyManrope,
        maxlines: 1,
        textAlign: TextAlign.center,
      ),
    ],
  );
}

Widget scoreBlock() {
  return SizedBox(
    width: 96.w,
    child: Column(
      children: [
        AppText(
          text: '1  -  0',
          textSize: 32.spMin,
          color: AppColors.whiteFCFDFD,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
        yHeight(8.h),
        AppText(
          text: '68.24',
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    ),
  );
}

class _MatchTabs extends StatelessWidget {
  final MatchDetailController controller;
  final int selectedIndex;

  const _MatchTabs({required this.controller, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: .7,
            color: AppColors.white.withValues(alpha: 0.15),
          ),
        ),
      ),
      child: Row(
        children: [
          for (var index = 0; index < controller.tabs.length; index++)
            Expanded(
              child: InkWell(
                onTap: () => controller.onTabTap(index),
                splashColor: AppColors.transparent,
                highlightColor: AppColors.transparent,
                child: SizedBox(
                  height: 25.h,
                  child: Column(
                    children: [
                      AppText(
                        text: controller.tabs[index],
                        color: selectedIndex == index
                            ? AppColors.white
                            : AppColors.grey929292,
                        fontWeight: FontWeight.w700,
                        textAlign: TextAlign.center,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                      const Spacer(),
                      Container(
                        height: 1.5.h,
                        color: selectedIndex == index
                            ? AppColors.amaranth
                            : AppColors.transparent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SelectedTabBody extends StatelessWidget {
  final int index;
  const _SelectedTabBody({required this.index});
  @override
  Widget build(BuildContext context) {
    switch (index) {
      case 1:
        return const LineupWidget();
      case 2:
        return const StaticsWidget();
      case 3:
        return const StandingsWidget();
      default:
        return const OverviewWidger();
    }
  }
}
