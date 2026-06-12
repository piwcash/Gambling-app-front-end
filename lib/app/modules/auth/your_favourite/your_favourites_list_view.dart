import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/sport_league_empty.dart';
import 'package:sportbetting/app/common_widget/sport_league_shimmer.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/sport_league_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'your_favourite_controller.dart';

class YourFavouritesListView extends GetView<YourFavouriteController> {
  const YourFavouritesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              yHeight(15.h),
              CommonHeader(title: AppStrings.yourFavorites),
              yHeight(21.h),
              CommonSearchField(),
              yHeight(15.h),
              GetBuilder<YourFavouriteController>(
                initState: (_) => controller.sportLeague(),
                builder: (controller) {
                  return Expanded(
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
                          if (controller.isLoadSportLeaue)
                            LeagueListShimmer()
                          else if (controller.sportLeagues.isEmpty)
                            EmptyLeagueView()
                          else
                            ...controller.sportLeagues.map(
                              (league) => Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: _LeagueCard(league: league),
                              ),
                            ),

                          AppText(
                            text: AppStrings.teamsAndClubs,
                            fontFamily: AppStrings.fontFamilyManrope,
                            color: AppColors.grey929292,
                            fontWeight: FontWeight.w500,
                          ),

                          yHeight(8.h),
                          const _TeamClubCard(
                            title: 'Manchester City',
                            subtitle: 'Premier League',
                          ),
                          yHeight(12.h),
                          const _TeamClubCard(
                            title: 'Arsenal',
                            subtitle: 'La Liga',
                          ),
                          yHeight(12.h),
                          const _TeamClubCard(
                            title: 'Manchester United',
                            subtitle: 'La Liga',
                          ),
                          yHeight(20.h),
                          CommonButton(
                            title: AppStrings.continues,
                            onPressed: () => Get.toNamed(Routes.TOP_UP),
                          ),
                          yHeight(24.h),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LeagueCard extends StatelessWidget {
  final Datas league;

  const _LeagueCard({required this.league});

  @override
  Widget build(BuildContext context) {
    final title = league.name ?? '';
    final shortCode = league.shortCode ?? '';
    final subtitle = shortCode.isEmpty ? 'League' : shortCode;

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
          if ((league.imagePath ?? '').trim().isNotEmpty)
            CustomCacheNetworkImage(
              img: league.imagePath!,
              width: 45.w,
              height: 45.w,
              shape: ImageShape.circle,
              fit: BoxFit.cover,
              backgroundColor: AppColors.black1C2024,
              errorWidget: _LeagueInitials(initials: _getInitials(title)),
            )
          else
            _LeagueInitials(initials: _getInitials(title)),
          xWidth(12.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title.isEmpty ? 'Unknown league' : title,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w700,
                  maxlines: 1,
                ),
                yHeight(2.h),
                AppText(
                  text: "$subtitle 10 teams",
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

class _LeagueInitials extends StatelessWidget {
  final String initials;

  const _LeagueInitials({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

String _getInitials(String value) {
  final words = value.trim().split(RegExp(r'\s+'));
  if (words.isEmpty || words.first.isEmpty) return '--';

  return words
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word[0].toUpperCase())
      .join();
}

class _TeamClubCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const _TeamClubCard({required this.title, required this.subtitle});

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
          AppAssets.iconsAddBtn.svg(),
        ],
      ),
    );
  }
}
