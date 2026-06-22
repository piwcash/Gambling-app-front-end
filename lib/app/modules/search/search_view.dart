import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/sport_league_shimmer.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/search/search_controller.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  @override
  void initState() {
    super.initState();
    Get.find<SearchNavController>();
  }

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
              GetBuilder<SearchNavController>(
                builder: (controller) => CommonSearchField(
                  controller: controller.searchController,
                  onChanged: controller.onSearchChanged,
                ),
              ),
              yHeight(15.h),
              Expanded(
                child: GetBuilder<SearchNavController>(
                  builder: (controller) {
                    if (controller.isLoadSearch) {
                      return SingleChildScrollView(
                        child: LeagueListShimmer().paddingOnly(top: 15.h),
                      );
                    }

                    final leagues = controller.filteredLeagues;
                    final isSearching = controller.searchQuery
                        .trim()
                        .isNotEmpty;
                    return SingleChildScrollView(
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
                          if (leagues.isEmpty)
                            SizedBox(
                              height: 350.h,
                              child: Center(
                                child: AppText(
                                  text: isSearching
                                      ? 'No leagues found'
                                      : 'No leagues available',
                                  color: AppColors.grey929292,
                                  fontFamily: AppStrings.fontFamilyManrope,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )
                          else
                            ...List.generate(leagues.length, (index) {
                              final league = leagues[index];
                              final name = league.name?.trim() ?? '';
                              final shortCode =
                                  league.shortCode?.trim() ?? 'Not update';
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: index == leagues.length - 1
                                      ? 0
                                      : 12.h,
                                ),
                                child: _LeagueCard(
                                  imagePath: league.imagePath?.trim() ?? '',
                                  title: name.isNotEmpty
                                      ? name
                                      : 'Unknown league',
                                  subtitle: shortCode,
                                ),
                              );
                            }),
                          yHeight(20.h),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//  onPressed: () => Get.toNamed(Routes.MATCH_DETAIL),
class _LeagueCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const _LeagueCard({
    required this.imagePath,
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
          if (imagePath.isNotEmpty)
            CustomCacheNetworkImage(
              img: imagePath,
              width: 45.w,
              height: 45.w,
              shape: ImageShape.circle,
              fit: BoxFit.contain,
              backgroundColor: AppColors.grey1C2024,
              errorWidget: Image.asset(
                AppAssets.imagesLeague,
                fit: BoxFit.contain,
              ),
            )
          else
            Image.asset(
              AppAssets.imagesLeague,
              width: 45.w,
              height: 45.w,
              fit: BoxFit.contain,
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
