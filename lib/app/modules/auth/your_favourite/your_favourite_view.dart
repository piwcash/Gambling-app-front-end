import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';

import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import '../../../constants/app_assets.dart';
import 'your_favourite_controller.dart';

class YourFavouriteView extends GetView<YourFavouriteController> {
  const YourFavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              yHeight(15.h),
              CommonHeader(title: AppStrings.yourFavorites),
              yHeight(24.h),
              AppText(
                text: AppStrings.favoriteDescription,
                color: AppColors.grey929292,
                fontWeight: FontWeight.w400,
                lineHeight: 1.35,
              ),

              yHeight(20.h),
              _FavoriteSection(
                title: AppStrings.clubs,
                counter: '2/4',
                teams: controller.clubFavorites,
              ),

              yHeight(20.h),
              _FavoriteSection(
                title: AppStrings.nationalTeams,
                counter: '1/4',
                teams: controller.nationalFavorites,
              ),
              const Spacer(),
              CommonButton(
                title: AppStrings.continues,
                onPressed: () => Get.toNamed(Routes.YOUR_FAVOURITES_LIST),
              ),
              yHeight(24.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _FavoriteSection extends StatelessWidget {
  final String title;
  final String counter;
  final List<FavoriteTeam> teams;

  const _FavoriteSection({
    required this.title,
    required this.counter,
    required this.teams,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            AppText(
              text: title,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            const Spacer(),
            AppText(
              text: counter,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w400,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
          ],
        ),
        yHeight(10.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = 8.w;
            final cardWidth = ((constraints.maxWidth - (spacing * 2)) / 3)
                .clamp(80.w, 115.w)
                .toDouble();
            final cardHeight = (cardWidth * 2).clamp(92.h, 115.h).toDouble();

            return Wrap(
              spacing: spacing,
              runSpacing: 10.h,
              children: [
                for (final team in teams)
                  _FavoriteTeamCard(
                    team: team,
                    width: cardWidth,
                    height: cardHeight,
                  ),
                _AddClubCard(width: cardWidth, height: cardHeight),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FavoriteTeamCard extends StatelessWidget {
  final FavoriteTeam team;
  final double width;
  final double height;

  const _FavoriteTeamCard({
    required this.team,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 9.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              AppAssets.imagesManchester.png(
                width: 55,
                height: 55,
                fit: BoxFit.contain,
              ),
              yHeight(8.h),
              SizedBox(
                width: double.infinity,
                child: AppText(
                  text: team.name,
                  textSize: 15.spMin,
                  fontWeight: FontWeight.w700,
                  maxlines: 1,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ),
              yHeight(2.h),
              SizedBox(
                width: double.infinity,
                child: AppText(
                  text: team.league,
                  color: AppColors.grey929292,
                  fontFamily: AppStrings.fontFamilyManrope,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w500,
                  maxlines: 1,
                  textAlign: TextAlign.center,
                ),
              ),
              const Spacer(),
            ],
          ),
          Positioned(
            right: -3.w,
            top: -3.h,
            child: AppAssets.iconsClose.svg(width: 20),
          ),
        ],
      ),
    );
  }
}

class _AddClubCard extends StatelessWidget {
  final double width;
  final double height;

  const _AddClubCard({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppAssets.iconsAdd.svg(width: 50.w),
          yHeight(10.h),
          AppText(
            text: AppStrings.addClub,
            textSize: 14.spMin,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }
}
