import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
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
                child: GetBuilder<FavouritesController>(
                  builder: (controller) {
                    if (controller.isFavouriteLoad) {
                      return const Center(
                        child: CircularProgressIndicator.adaptive(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.amaranth,
                          ),
                        ),
                      );
                    }

                    return Obx(
                      () => _FavouritesList(
                        favourites: controller.filteredFavourites,
                        isSearching: controller.searchQuery.value
                            .trim()
                            .isNotEmpty,
                        onRefresh: controller.favouriteListCall,
                        onRemove: controller.removeFavourite,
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

class _FavouritesList extends StatelessWidget {
  final List<FavouriteMatchGroup> favourites;
  final bool isSearching;
  final Future<void> Function() onRefresh;
  final void Function({String? fixtureId, String? teamId}) onRemove;

  const _FavouritesList({
    required this.favourites,
    required this.isSearching,
    required this.onRefresh,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.amaranth,
      backgroundColor: AppColors.black0D1114,
      onRefresh: onRefresh,
      child: favourites.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: 400.h,
                  child: Center(
                    child: AppText(
                      text: isSearching
                          ? 'No favourites found'
                          : 'No favourite teams available',
                      color: AppColors.grey929292,
                      textSize: 15.spMin,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                  ),
                ),
              ],
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 24.h),
              itemBuilder: (context, index) {
                return _FavouriteTeamCard(
                  favouriteItem: favourites[index],
                  onRemove: onRemove,
                );
              },
              separatorBuilder: (context, index) => yHeight(12.h),
              itemCount: favourites.length,
            ),
    );
  }
}

class _FavouriteTeamCard extends StatelessWidget {
  final FavouriteMatchGroup favouriteItem;
  final void Function({String? fixtureId, String? teamId}) onRemove;

  const _FavouriteTeamCard({
    required this.favouriteItem,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final firstItem = favouriteItem.items.isNotEmpty
        ? favouriteItem.items.first
        : null;
    final secondItem = favouriteItem.items.length > 1
        ? favouriteItem.items[1]
        : firstItem;
    final firstTeam = firstItem?.team;
    final secondTeam = secondItem?.team;

    return GestureDetector(
      child: Container(
        height: 77.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                final teamId = firstItem?.teamId ?? firstTeam?.id;
                final fixtureId =
                    firstItem?.fixtureId ?? favouriteItem.fixtureId;
                if (fixtureId != null && teamId != null) {
                  onRemove(
                    fixtureId: fixtureId.toString(),
                    teamId: teamId.toString(),
                  );
                }
              },
              child: AppAssets.iconsFullFavourites.svg(
                width: 20.w,
                height: 20.w,
                color: AppColors.redFF2C32,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomCacheNetworkImage(
                  img: firstTeam?.imagePath ?? '',
                  width: 45.w,
                  height: 45.w,
                  fit: BoxFit.contain,
                  shape: ImageShape.circle,
                ),
                xWidth(10.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: firstTeam?.name?.split(' ').first ?? 'Unknown team',
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppStrings.fontFamilyManrope,
                      maxlines: 1,
                    ),
                    yHeight(4.h),
                    AppText(
                      text: firstTeam?.shortCode ?? '',
                      textSize: 12.spMin,
                      color: AppColors.grey929292,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyManrope,
                      maxlines: 1,
                    ),
                  ],
                ),
                Spacer(),
                AppText(
                  text: "Vs",
                  color: AppColors.grey676D73,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                  textSize: 15,
                  maxlines: 1,
                ),
                Spacer(),
                // Vs
                CustomCacheNetworkImage(
                  img: secondTeam?.imagePath ?? '',
                  width: 45.w,
                  height: 45.w,
                  fit: BoxFit.contain,
                  shape: ImageShape.circle,
                ),
                xWidth(10.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text:
                          secondTeam?.name?.split(' ').first ?? 'Unknown team',
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppStrings.fontFamilyManrope,
                      maxlines: 1,
                    ),
                    yHeight(4.h),
                    AppText(
                      text: secondTeam?.shortCode ?? '',
                      textSize: 12.spMin,
                      color: AppColors.grey929292,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyManrope,
                      maxlines: 1,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
