import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'favourites_controller.dart';

class FavouritesView extends GetView<FavouritesController> {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              yHeight(15.h),
              AppText(
                text: AppStrings.favourite,
                textSize: 24.spMin,
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(15.h),
              CommonSearchField(
                controller: controller.searchController,
                onChanged: controller.onSearchChanged,
              ),
              yHeight(14.h),
              Expanded(
                child: Obx(
                  () => _FavouritesList(
                    favourites: controller.filteredFavourites,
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

class _FavouritesList extends StatelessWidget {
  final List<FavouriteTeamModel> favourites;

  const _FavouritesList({required this.favourites});

  @override
  Widget build(BuildContext context) {
    if (favourites.isEmpty) {
      return Center(
        child: AppText(
          text: 'No favourites found',
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 24.h),
      itemBuilder: (context, index) {
        return _FavouriteTeamCard(team: favourites[index]);
      },
      separatorBuilder: (context, index) => yHeight(12.h),
      itemCount: favourites.length,
    );
  }
}

class _FavouriteTeamCard extends StatelessWidget {
  final FavouriteTeamModel team;

  const _FavouriteTeamCard({required this.team});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.MATCH_DETAIL),
      child: Container(
        height: 64.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: Row(
          children: [
            AppAssets.imagesManchester.png(
              width: 48.w,
              height: 48.w,
              fit: BoxFit.contain,
            ),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: team.name,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                  yHeight(4.h),
                  AppText(
                    text: team.league,
                    textSize: 12.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ],
              ),
            ),
            AppAssets.iconsFullFavourites.svg(
              width: 20.w,
              height: 20.w,
              color: AppColors.redFF2C32,
            ),
          ],
        ),
      ),
    );
  }
}
