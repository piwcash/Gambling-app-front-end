import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/common_search_field.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'vote_best_player_controller.dart';

class VoteBestPlayerView extends GetView<VoteBestPlayerController> {
  const VoteBestPlayerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(10.h),
              Obx(() => CommonHeader(title: controller.voteScreenTitle)),
              yHeight(20.h),
              CommonSearchField(
                controller: controller.searchController,
                hintText: 'Search player...',
                onChanged: controller.onSearchChanged,
              ),
              yHeight(10.h),
              Obx(
                () => _FilterTabs(
                  selectedFilter: controller.selectedTeam.value,
                  homeTeamName: controller.homeTeamName,
                  awayTeamName: controller.awayTeamName,
                  onAllPlayersTap: controller.onAllPlayersTap,
                  onHomeTeamTap: controller.onHomeTeamTap,
                  onAwayTeamTap: controller.onAwayTeamTap,
                ),
              ),
              yHeight(15.h),
              Expanded(
                child: Obx(
                  () => _PlayerList(
                    players: controller.filteredPlayers,
                    onPlayerTap: controller.onPlayerTap,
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

class _FilterTabs extends StatelessWidget {
  final String selectedFilter;
  final String homeTeamName;
  final String awayTeamName;
  final VoidCallback onAllPlayersTap;
  final VoidCallback onHomeTeamTap;
  final VoidCallback onAwayTeamTap;

  const _FilterTabs({
    required this.selectedFilter,
    required this.homeTeamName,
    required this.awayTeamName,
    required this.onAllPlayersTap,
    required this.onHomeTeamTap,
    required this.onAwayTeamTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterChip(
          title: VotePlayerFilter.all,
          isSelected: selectedFilter == VotePlayerFilter.all,
          onTap: onAllPlayersTap,
        ),
        xWidth(10.w),
        _FilterChip(
          title: homeTeamName,
          isSelected: selectedFilter == homeTeamName,
          onTap: onHomeTeamTap,
        ),
        xWidth(10.w),
        _FilterChip(
          title: awayTeamName,
          isSelected: selectedFilter == awayTeamName,
          onTap: onAwayTeamTap,
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 32.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.amaranth : AppColors.transparent,
            borderRadius: BorderRadius.circular(9.r),
            border: Border.all(
              color: isSelected
                  ? AppColors.amaranth
                  : AppColors.white.withValues(alpha: 0.12),
            ),
          ),
          child: AppText(
            text: title,
            color: isSelected ? AppColors.white : AppColors.grey929292,
            fontWeight: FontWeight.w700,
            textAlign: TextAlign.center,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
        ),
      ),
    );
  }
}

class _PlayerList extends StatelessWidget {
  final List<VotePlayerModel> players;
  final ValueChanged<VotePlayerModel> onPlayerTap;

  const _PlayerList({required this.players, required this.onPlayerTap});

  @override
  Widget build(BuildContext context) {
    if (players.isEmpty) {
      return Center(
        child: AppText(
          text: 'No players found',
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w600,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 26.h),
      itemBuilder: (context, index) {
        return _PlayerCard(
          player: players[index],
          onTap: () => onPlayerTap(players[index]),
        );
      },
      separatorBuilder: (context, index) => yHeight(10.h),
      itemCount: players.length,
    );
  }
}

class _PlayerCard extends StatelessWidget {
  final VotePlayerModel player;
  final VoidCallback onTap;

  const _PlayerCard({required this.player, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9.r),
      child: Container(
        height: 61.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.07)),
        ),
        child: Row(
          children: [
            CustomCacheNetworkImage(
              img: player.imagePath,
              width: 38.w,
              height: 38.w,
              fit: BoxFit.cover,
              shape: ImageShape.circle,
            ),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: player.name,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                  yHeight(2.h),
                  AppText(
                    text: player.team,
                    color: AppColors.grey929292,
                    textSize: 12.spMin,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ],
              ),
            ),
            AppText(
              text: '${player.votePercent}%',
              color: AppColors.white,
              fontWeight: FontWeight.w700,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            xWidth(9.w),
            AppAssets.iconsChevronDown.svg(),
          ],
        ),
      ),
    );
  }
}
