import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/search/search_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class SearchView extends GetView<SearchNavController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(15.h),
              CommonHeader(title: AppStrings.search),
              yHeight(21.h),
              CommonSearchField(),
              yHeight(15.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.leaguesAndCompetitions,
                        fontFamily: AppStrings.fontFamilyManrope,
                        color: AppColors.grey929292,
                        fontWeight: FontWeight.w500,
                      ),
                      yHeight(8.h),
                      const _LeagueCard(
                        initials: 'PL',
                        title: 'Premier League',
                        subtitle: 'England - 20 teams',
                      ),
                      yHeight(12.h),
                      const _LeagueCard(
                        initials: 'LL',
                        title: 'La Liga',
                        subtitle: 'Spain - 20 teams',
                      ),
                      yHeight(15.h),

                      AppText(
                        text: AppStrings.teamsAndClubs,
                        fontFamily: AppStrings.fontFamilyManrope,
                        color: AppColors.grey929292,
                        fontWeight: FontWeight.w500,
                      ),

                      yHeight(8.h),
                      TeamClubCard(
                        title: 'Manchester City',
                        subtitle: 'Premier League',
                        onPressed: () => Get.toNamed(Routes.MATCH_DETAIL),
                      ),
                      yHeight(12.h),
                      const TeamClubCard(title: 'Arsenal', subtitle: 'La Liga'),
                      yHeight(12.h),
                      const TeamClubCard(
                        title: 'Manchester United',
                        subtitle: 'La Liga',
                      ),
                      yHeight(20.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LeagueCard extends StatelessWidget {
  final String initials;
  final String title;
  final String subtitle;

  const _LeagueCard({
    required this.initials,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 45.w,
            height: 45.w,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.redC62929, AppColors.yellowD28D0E],
              ),
            ),
            child: AppText(
              text: initials,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyManrope,
              fontWeight: FontWeight.w500,
            ),
          ),
          xWidth(12.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w700,
                  maxlines: 1,
                ),
                yHeight(2.h),
                AppText(
                  text: subtitle,
                  color: AppColors.grey929292,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w500,
                  maxlines: 1,
                ),
              ],
            ),
          ),
          AppAssets.iconsChevronDown.svg(),
        ],
      ),
    );
  }
}

class TeamClubCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onPressed;

  const TeamClubCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 64.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: Row(
          children: [
            AppAssets.imagesManchester.png(
              width: 50,
              height: 50,
              fit: BoxFit.contain,
            ),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,
                    fontFamily: AppStrings.fontFamilyManrope,
                    fontWeight: FontWeight.w700,
                    maxlines: 1,
                  ),
                  yHeight(2.h),
                  AppText(
                    text: subtitle,
                    color: AppColors.grey929292,
                    textSize: 12.spMin,
                    fontWeight: FontWeight.w500,
                    maxlines: 1,
                  ),
                ],
              ),
            ),
            AppAssets.iconsChevronDown.svg(),
          ],
        ),
      ),
    );
  }
}
